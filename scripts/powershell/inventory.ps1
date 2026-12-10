<#
.SYNOPSIS
    inventory.ps1 - collect hardware and network facts about this Windows machine
    and append one line to a CSV file.

.DESCRIPTION
    Collects: timestamp, hostname, OS and version, CPU, RAM, disk C: total/free,
    IP and MAC address, uptime. Appends one line per run to the CSV given in -CsvPath.
    The columns are the same as in the Linux script (see scripts/README.md).
    The script only reads information; it does not change anything on the machine.

    Author: Tolganay Nursapa (drafted with the help of Claude)

.PARAMETER CsvPath
    Path of the CSV file to append to. Created with a header line if it does not exist.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\inventory.ps1 -CsvPath .\inventory.csv

.NOTES
    Exit codes: 0 = success, 1 = error, 2 = wrong usage.
#>
param(
    [string]$CsvPath
)

# --- 1. Check arguments: print usage and exit 2 if -CsvPath is missing --------
if ([string]::IsNullOrWhiteSpace($CsvPath)) {
    Write-Host "Usage: powershell -ExecutionPolicy Bypass -File .\inventory.ps1 -CsvPath <file.csv>"
    Write-Host "Example: powershell -ExecutionPolicy Bypass -File .\inventory.ps1 -CsvPath .\inventory.csv"
    exit 2
}

$ErrorActionPreference = 'Stop'   # any error jumps to catch below
# Numbers must use a dot (12.5), not a comma (12,5), whatever the Windows language is
$inv = [System.Globalization.CultureInfo]::InvariantCulture

try {
    # --- 2. Collect the facts --------------------------------------------------
    $os   = Get-CimInstance Win32_OperatingSystem
    $cs   = Get-CimInstance Win32_ComputerSystem
    $cpu  = (Get-CimInstance Win32_Processor | Select-Object -First 1).Name.Trim()
    $disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

    $ramGb       = [math]::Round($cs.TotalPhysicalMemory / 1GB, 1)
    $diskTotalGb = [math]::Round($disk.Size / 1GB, 1)
    $diskFreeGb  = [math]::Round($disk.FreeSpace / 1GB, 1)
    $uptimeHours = [math]::Round(((Get-Date) - $os.LastBootUpTime).TotalHours, 1)

    # IP and MAC: prefer the internal lab network 192.168.100.x (VMnet1);
    # on a machine without it, take the first real IPv4 address.
    $ips = Get-NetIPAddress -AddressFamily IPv4 |
           Where-Object { $_.IPAddress -notlike '127.*' -and $_.IPAddress -notlike '169.254.*' }
    $ipObj = $ips | Where-Object { $_.IPAddress -like '192.168.100.*' } | Select-Object -First 1
    if (-not $ipObj) { $ipObj = $ips | Select-Object -First 1 }
    $ip  = $ipObj.IPAddress
    $mac = (Get-NetAdapter -InterfaceIndex $ipObj.InterfaceIndex).MacAddress -replace '-', ':'

    # --- 3. Build one CSV line, same columns as the Linux script ---------------
    $values = @(
        (Get-Date -Format 's'),                 # timestamp, e.g. 2026-12-10T14:30:00
        $env:COMPUTERNAME,                      # hostname
        $os.Caption,                            # os
        $os.Version,                            # os_version
        $cpu,                                   # cpu
        $ramGb.ToString('0.0', $inv),           # ram_gb
        $diskTotalGb.ToString('0.0', $inv),     # disk_total_gb
        $diskFreeGb.ToString('0.0', $inv),      # disk_free_gb
        $ip,                                    # ip
        $mac,                                   # mac
        $uptimeHours.ToString('0.0', $inv)      # uptime_hours
    )
    # A comma inside a value would break the CSV columns, so replace it
    $line = ($values | ForEach-Object { "$_" -replace ',', ' ' }) -join ','

    # --- 4. Append to the CSV (write the header first if the file is new) ------
    $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
    if (-not (Test-Path -LiteralPath $CsvPath)) {
        $header = 'timestamp,hostname,os,os_version,cpu,ram_gb,disk_total_gb,disk_free_gb,ip,mac,uptime_hours'
        [System.IO.File]::WriteAllText($CsvPath, $header + "`r`n", $utf8NoBom)
    }
    [System.IO.File]::AppendAllText((Resolve-Path -LiteralPath $CsvPath), $line + "`r`n", $utf8NoBom)

    Write-Host "Inventory line added to $CsvPath"
    Write-Host $line
    exit 0
}
catch {
    Write-Error "Inventory failed: $($_.Exception.Message)"
    exit 1
}
