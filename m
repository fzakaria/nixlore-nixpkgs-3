From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fwupd:_1.4.0_=E2=86=92_1.4.1?=
Date: Tue, 05 May 2020 22:54:48 +0000
Message-ID: <87017.c624348451@nixpkgs.nixlore.dev>
In-Reply-To: <87017@nixpkgs.nixlore.dev>
References: <87017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87017#issuecomment-624348451
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebooting now and will report back after that.

```
 fwupdmgr update                                                                                                                                                                                                                                            
• Thunderbolt Controller has the latest available firmware version
• Embedded Controller has the latest available firmware version
• Intel Management Engine has the latest available firmware version
Upgrade available for SAMSUNG MZVLB1T0HALR-000L7 from 4L2QEXA7 to 5L2QEXA7
20KH006MGE must remain plugged into a power source for the duration of the update to avoid damage. Continue with update? [Y|n]: y
Downloading 5L2QEXA7 for SAMSUNG MZVLB1T0HALR-000L7...
Fetching firmware https://fwupd.org/downloads/e92c5057bd3b380406a77c3e3eb52746d1a4292e445a3a992467295a656d7744-Lenovo-SAMSUNG-PM981-NVMe-5L2QEXA7_512GB_1TB.cab
Downloading…             [***************************************]
Decompressing…           [***************************************]
Authenticating…          [***************************************]
Updating SAMSUNG MZVLB1T0HALR-000L7…                             ]
Writing…                 [***************************************]
Successfully installed firmware
Upgrade available for System Firmware from 0.1.45 to 0.1.46
20KH006MGE must remain plugged into a power source for the duration of the update to avoid damage. Continue with update? [Y|n]: y
Downloading 0.1.46 for System Firmware...
Fetching firmware https://fwupd.org/downloads/4fdc16ff0f0dda2fb1a057a295d219aada69a1ef48c77e389bcfe2b88bedf1c7-Lenovo-ThinkPad-X1Carbon6th-SystemFirmware-1.46.cab
Downloading…             [***************************************]
Decompressing…           [***************************************]
Authenticating…          [***************************************]
Updating System Firmware…[***************************************]
Scheduling…              [***************************************]
Successfully installed firmware: Platform firmware measurement unavailable. Secure boot is disabled in BIOS setup, enabling it may fix this issue
• UEFI Device Firmware has no available firmware updates

An update requires a reboot to complete. Restart now? [y|N]: 
```
