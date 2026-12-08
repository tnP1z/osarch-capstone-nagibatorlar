# Architecture

_Draft, week 10–11. Will be updated once the environment boots (week 12)._

## Diagram

    Host laptop (Kadirzhan, Windows 11), VMware Workstation Pro
    ┌───────────────────────────────────────────────────────┐
    │   win01 (Windows 11)              lnx01 (Ubuntu 24.04) │
    │   192.168.100.10                  192.168.100.20       │
    │        │                              │      │         │
    │        └──────── VMnet1 host-only ────┘      │         │
    │                192.168.100.0/24              │         │
    │                                       VMnet8 NAT       │
    └───────────────────────────────────────────┼───────────┘
                                                  │
                                              Internet (apt only)

## Machines

| Node | OS | Role | vCPU / RAM / Disk | Network adapters |
|---|---|---|---|---|
| win01 | Windows 11 (virtual TPM enabled) | Employee workstation: uses the file share, connects to Linux over SSH | 2 / 4 GB / 64 GB | VMnet1 (host-only) |
| lnx01 | Ubuntu Server 24.04 LTS, no desktop | Server: Samba file share, SSH, scheduled backup | 1 / 2 GB / 25 GB | VMnet1 (host-only), VMnet8 (NAT) |

## Addressing table

| Host | Interface | IP | Mask | Gateway | DNS |
|---|---|---|---|---|---|
| win01 | VMnet1 | 192.168.100.10 | 255.255.255.0 (/24) | none | none — names via `hosts` file |
| lnx01 | VMnet1 | 192.168.100.20 | 255.255.255.0 (/24) | none | names via `/etc/hosts` |
| lnx01 | VMnet8 | DHCP from VMware NAT | /24 | VMware NAT gateway (DHCP) | VMware NAT DNS (DHCP) |

Name resolution: each node has the other in its hosts file
(`C:\Windows\System32\drivers\etc\hosts` on Windows, `/etc/hosts` on Linux),
so `ping lnx01` and `ping win01` work without a DNS server.

## Services

| Service | Runs on | Used from | How |
|---|---|---|---|
| Samba share `shared` | lnx01 | win01 | `\\lnx01\shared` in File Explorer |
| SSH | lnx01 | win01 | `ssh admin@lnx01` |

## Accounts and groups

| Group | On | Can | Cannot |
|---|---|---|---|
| admins | both nodes | install software, manage users, use sudo / local admin | — |
| staff | both nodes | log in, use their folder on the share | sudo, install software, change system settings |

## Reasoning

- Why VMware, host-only + NAT, Samba: see `decisions.md`, decisions 2–4. Why these operating systems: decision 5.
- Static addresses because the brief requires them, and because a name in `hosts` only works if the address never changes.
- No gateway on the host-only network: there is nothing behind it to route to. Only lnx01 has a route out, through its NAT adapter.
- Both VMs together use about 6 GB RAM, which leaves room for the host on a 16 GB laptop.