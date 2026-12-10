# Decision log

One entry per decision, newest at the bottom. Write it the same day the decision is made.
At the defence, any member may be asked about any decision — read this file before week 16.

Template:

```
## Decision N: <short title>
**Date:** dd.mm.2026
**Author:** <name>
**Considered:** option A, option B, option C
**Chose:** …
**Why:** …
**Cost:** what we give up by choosing this.
```

---

## Decision 1: one shared repository with fixed structure
**Date:** 24.11.2026
**Author:** Kadirzhan
**Considered:** one repository per member; one shared repository
**Chose:** one shared public repository, structure from the brief
**Why:** the brief requires it, and teamwork is graded on a single commit history.
**Cost:** all three of us push to the same branch, so we must pull before pushing to avoid conflicts.

## Decision 2: VMware Workstation Pro as the hypervisor
**Date:** 08.12.2026
**Author:** Kadirzhan
**Considered:** VMware Workstation Pro, Oracle VirtualBox, Hyper-V
**Chose:** VMware Workstation Pro
**Why:** the whole team already used it in the labs, so nobody loses time learning a new tool. It has been free for personal and educational use since November 2024, and it supports the virtual TPM that a Windows 11 guest requires.
**Cost:** downloading it requires a Broadcom account, which adds a step for anyone deploying the environment for the first time. Hyper-V would need no install, but it is not available on Windows Home.

## Decision 3: host-only network with static addresses, NAT only on Linux
**Date:** 08.12.2026
**Author:** Kadirzhan
**Considered:** NAT only, bridged, host-only
**Chose:** host-only network 192.168.100.0/24 (VMnet1) with static addresses on both nodes, plus a second NAT adapter (VMnet8) on the Linux node only
**Why:** the internal network must behave the same at home, in the dormitory and on campus. Host-only does not depend on the external Wi-Fi. Bridged would take addresses from whatever network the laptop is on and could change during the demo. Only Linux needs internet access (apt), so only Linux gets the NAT adapter.
**Cost:** the nodes cannot be reached from another physical machine, and Windows has no internet access. Acceptable for a teaching lab, not for a real office.

## Decision 4: Samba file share as the Linux service
**Date:** 08.12.2026
**Author:** Kadirzhan
**Considered:** Samba file share, nginx intranet page
**Chose:** Samba
**Why:** one service covers three requirements: Windows users open the share as \\lnx01\shared, the onboarding script gives each new user a personal folder on it, and the backup script backs it up.
**Cost:** Samba has more settings and permissions to get wrong than a static nginx page, and SMB traffic is unencrypted by default on the internal network.

## Decision 5: Ubuntu Server 24.04 and Windows 11
**Date:** 08.12.2026
**Author:** Marzhan
**Considered:** Ubuntu Server 24.04, Debian 12; Windows 10, Windows 11
**Chose:** Ubuntu Server 24.04 LTS without a desktop; Windows 11
**Why:** Ubuntu 24.04 is the version used in the course labs and is supported until 2029. No desktop keeps the Linux VM at 1–2 GB RAM so both VMs fit on one laptop. Windows 11 matches the demo laptop and is what a startup would buy today; Windows 10 no longer gets free security updates since October 2025.
**Cost:** Ubuntu without a desktop is managed only from the command line. Windows 11 needs a virtual TPM in VMware (which encrypts part of the VM files) and at least 4 GB RAM, more than Windows 10.


## Decision 6: Windows 11 Pro and English as the system language on all nodes
**Date:** 10.12.2026
**Author:** Kadirzhan
**Considered:** Windows 11 Home, Windows 11 Pro, Windows 11 LTSC; English or Russian system language
**Chose:** Windows 11 Pro (unactivated, from the official Microsoft ISO), English (United States) on both nodes
**Why:** Pro has the Local Users and Groups console and Group Policy, which we need for the staff/admins groups; Home does not. LTSC is only a 90-day evaluation. Built-in group names depend on the system language (Administrators vs Администраторы), so the scripts would break on a node in another language; one language everywhere keeps them portable.
**Cost:** the unactivated copy shows an "Activate Windows" watermark and limits personalisation; a real company would buy Pro licences. Russian-speaking users would get an English interface.