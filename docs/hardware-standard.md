# Hardware standard

_Owner: Tolganay. Prices checked on Kaspi.kz (Almaty) on 10.12.2026._

The company has 15 people: 6 developers, 6 sales and operations, 3 management.
One model per role, all on Windows 11 Pro, so every laptop is managed by the same scripts
(onboarding and inventory in PowerShell) and the same group policies.

| Role | People | Model | CPU | RAM | Storage | Price (KZT) | Subtotal (KZT) | Where checked | Date checked |
|---|---|---|---|---|---|---|---|---|---|
| Developer | 6 | Lenovo ThinkPad T14 Gen 5 (21MLA04CD) | Intel Core Ultra 7 155H, 16 cores | 32 GB | 1 TB SSD (NVMe) | 989 990 | 5 939 940 | Kaspi.kz | 10.12.2026 |
| Sales and operations | 6 | ASUS Vivobook 15 (X1504VA-BQ1143X) | Intel Core i5-1335U, 10 cores | 16 GB | 512 GB SSD | 386 844 | 2 321 064 | Kaspi.kz | 10.12.2026 |
| Management | 3 | Lenovo ThinkPad X1 Carbon Gen 14 (21V700BGFW) | Intel Core Ultra 5 325 | 32 GB | 512 GB SSD | 1 617 695 | 4 853 085 | Kaspi.kz | 10.12.2026 |
| **Total for 15** | **15** | | | | | | **13 114 089** | | |

## Why these specs

- **CPU.** Developers compile code and run virtual machines and containers, so they get a CPU with many cores: the hypervisor gives each VM its own virtual cores, and more physical cores means the host stays responsive while VMs run. Sales and management mostly run a browser, office apps and a CRM, which are light on CPU, so a mid-range low-power CPU is enough and gives longer battery life.
- **RAM.** RAM is the first thing that runs out when several programs or VMs run at once; when it does, the OS starts swapping to disk and everything slows down. In our own lab, one Windows VM plus one Linux VM already needs about 6 GB on top of the host OS, so developers get 32 GB. 16 GB is enough for a browser with many tabs, office apps and video calls. Management gets 32 GB because their model is only sold in that configuration.
- **Storage.** Every model has an SSD, not an HDD: an SSD has no moving parts, so boot, app start-up and file search are many times faster, and it survives being carried around. Developers get 1 TB because VM disks and container images take tens of GB each; 512 GB is enough for documents and apps.
- **Windows 11 Pro on all models.** Pro (not Home) supports BitLocker disk encryption, Group Policy and joining a company domain, so a lost laptop does not leak data and settings can be applied centrally. One OS everywhere means our PowerShell onboarding and inventory scripts cover the whole company.

## Rejected option

- **MacBook Air 13 M4 (16 GB / 512 GB, 729 897 KZT) for management.** It would save 2 663 394 KZT in total, but macOS is not covered by our onboarding and inventory scripts, and it would be the only OS in the company that needs separate support. We chose one OS for everyone.
