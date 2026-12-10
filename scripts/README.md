# Scripts

## Inventory CSV format (same on both nodes)

Both `bash/inventory.sh` and `powershell/inventory.ps1` append one line per run to `inventory.csv`
with exactly these columns, in this order:

timestamp,hostname,os,os_version,cpu,ram_gb,disk_total_gb,disk_free_gb,ip,mac,uptime_hours

- `timestamp`: ISO 8601, e.g. 2026-12-10T14:30:00
- `ram_gb`, `disk_*_gb`: numbers, one decimal
- `ip`, `mac`: of the VMnet1 (host-only) interface
- `uptime_hours`: number, one decimal
