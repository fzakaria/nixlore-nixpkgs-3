From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suspend to RAM does not work
Date: Fri, 13 Mar 2020 17:38:42 +0000
Message-ID: <78286.c598837392@nixpkgs.nixlore.dev>
In-Reply-To: <78286@nixpkgs.nixlore.dev>
References: <78286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78286#issuecomment-598837392
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 3月 13 18:33:21 tejo systemd[1]: Starting Pre-Sleep Actions...
 3月 13 18:33:21 tejo systemd[1]: pre-sleep.service: Succeeded.
 3月 13 18:33:21 tejo systemd[1]: Started Pre-Sleep Actions.
 3月 13 18:33:21 tejo systemd[1]: Reached target Sleep.
 3月 13 18:33:21 tejo systemd[1]: Starting Suspend...
 3月 13 18:33:21 tejo systemd-sleep[9712]: Suspending system...
 3月 13 18:33:21 tejo kernel: PM: suspend entry (deep)
 3月 13 18:33:28 tejo kernel: Filesystems sync: 0.066 seconds
 3月 13 18:33:28 tejo kernel: Freezing user space processes ... (elapsed 0.001 seconds) done.
 3月 13 18:33:28 tejo kernel: OOM killer disabled.
 3月 13 18:33:28 tejo kernel: Freezing remaining freezable tasks ... (elapsed 0.001 seconds) done.
 3月 13 18:33:28 tejo kernel: printk: Suspending console(s) (use no_console_suspend to debug)
 3月 13 18:33:28 tejo kernel: serial 00:04: disabled
 3月 13 18:33:28 tejo kernel: sd 9:0:0:0: [sdb] Synchronizing SCSI cache
 3月 13 18:33:28 tejo kernel: sd 1:0:0:0: [sda] Synchronizing SCSI cache
 3月 13 18:33:28 tejo kernel: sd 9:0:0:0: [sdb] Stopping disk
 3月 13 18:33:28 tejo kernel: sd 1:0:0:0: [sda] Stopping disk
 3月 13 18:33:28 tejo kernel: ACPI: Preparing to enter system sleep state S3
 3月 13 18:33:28 tejo kernel: PM: Saving platform NVS memory
 3月 13 18:33:28 tejo kernel: Disabling non-boot CPUs ...
 3月 13 18:33:28 tejo kernel: smpboot: CPU 1 is now offline
 3月 13 18:33:28 tejo kernel: smpboot: CPU 2 is now offline
 3月 13 18:33:28 tejo kernel: smpboot: CPU 3 is now offline
 3月 13 18:33:28 tejo kernel: smpboot: CPU 4 is now offline
 3月 13 18:33:28 tejo kernel: smpboot: CPU 5 is now offline
 3月 13 18:33:28 tejo kernel: smpboot: CPU 6 is now offline
 3月 13 18:33:28 tejo kernel: smpboot: CPU 7 is now offline
 3月 13 18:33:28 tejo kernel: ACPI: Low-level resume complete
 3月 13 18:33:28 tejo kernel: PM: Restoring platform NVS memory
 3月 13 18:33:28 tejo kernel: Enabling non-boot CPUs ...
 3月 13 18:33:28 tejo kernel: x86: Booting SMP configuration:
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 1 APIC 0x2
 3月 13 18:33:28 tejo kernel: microcode: CPU1: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU1 is up
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 2 APIC 0x4
 3月 13 18:33:28 tejo kernel: microcode: CPU2: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU2 is up
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 3 APIC 0x6
 3月 13 18:33:28 tejo kernel: microcode: CPU3: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU3 is up
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 4 APIC 0x1
 3月 13 18:33:28 tejo kernel: microcode: CPU4: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU4 is up
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 5 APIC 0x3
 3月 13 18:33:28 tejo kernel: microcode: CPU5: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU5 is up
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 6 APIC 0x5
 3月 13 18:33:28 tejo kernel: microcode: CPU6: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU6 is up
 3月 13 18:33:28 tejo kernel: smpboot: Booting Node 0 Processor 7 APIC 0x7
 3月 13 18:33:28 tejo kernel: microcode: CPU7: patch_level=0x08101016
 3月 13 18:33:28 tejo kernel: CPU7 is up
 3月 13 18:33:28 tejo kernel: ACPI: Waking up from system sleep state S3
 3月 13 18:33:28 tejo kernel: usb usb1: root hub lost power or was reset
 3月 13 18:33:28 tejo kernel: usb usb2: root hub lost power or was reset
 3月 13 18:33:28 tejo kernel: serial 00:04: activated
 3月 13 18:33:28 tejo kernel: [drm] PCIE GART of 1024M enabled (table at 0x000000F400900000).
 3月 13 18:33:28 tejo kernel: [drm] PSP is resuming...
 3月 13 18:33:28 tejo kernel: sd 1:0:0:0: [sda] Starting disk
 3月 13 18:33:28 tejo kernel: sd 9:0:0:0: [sdb] Starting disk
 3月 13 18:33:28 tejo kernel: [drm] reserve 0x400000 from 0xf47f800000 for PSP TMR
 3月 13 18:33:28 tejo kernel: [drm] psp command failed and response status is (0x7)
 3月 13 18:33:28 tejo kernel: amdgpu: [powerplay] dpm has been enabled
 3月 13 18:33:28 tejo kernel: [drm] VCN decode and encode initialized successfully(under SPG Mode).
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring gfx uses VM inv eng 0 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.0.0 uses VM inv eng 1 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.1.0 uses VM inv eng 4 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.2.0 uses VM inv eng 5 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.3.0 uses VM inv eng 6 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.0.1 uses VM inv eng 7 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.1.1 uses VM inv eng 8 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.2.1 uses VM inv eng 9 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring comp_1.3.1 uses VM inv eng 10 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring kiq_2.1.0 uses VM inv eng 11 on hub 0
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring sdma0 uses VM inv eng 0 on hub 1
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring vcn_dec uses VM inv eng 1 on hub 1
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring vcn_enc0 uses VM inv eng 4 on hub 1
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring vcn_enc1 uses VM inv eng 5 on hub 1
 3月 13 18:33:28 tejo kernel: amdgpu 0000:08:00.0: ring vcn_jpeg uses VM inv eng 6 on hub 1
 3月 13 18:33:28 tejo kernel: ata1: SATA link down (SStatus 0 SControl 300)
 3月 13 18:33:28 tejo kernel: ata6: SATA link down (SStatus 0 SControl 300)
 3月 13 18:33:28 tejo kernel: ata5: SATA link down (SStatus 0 SControl 300)
 3月 13 18:33:28 tejo kernel: usb 1-1: reset high-speed USB device number 2 using xhci_hcd
 3月 13 18:33:28 tejo kernel: ata10: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
 3月 13 18:33:28 tejo kernel: ata10.00: configured for UDMA/133
 3月 13 18:33:28 tejo kernel: usb 1-7: reset full-speed USB device number 4 using xhci_hcd
 3月 13 18:33:28 tejo kernel: usb 1-6: reset full-speed USB device number 3 using xhci_hcd
 3月 13 18:33:28 tejo kernel: usb 1-10: reset full-speed USB device number 5 using xhci_hcd
 3月 13 18:33:28 tejo kernel: igb 0000:03:00.0 enp3s0: igb: enp3s0 NIC Link is Up 1000 Mbps Full Duplex, Flow Control: RX/TX
 3月 13 18:33:28 tejo kernel: ata2: SATA link up 6.0 Gbps (SStatus 133 SControl 300)
 3月 13 18:33:28 tejo kernel: ata2.00: configured for UDMA/133
 3月 13 18:33:28 tejo kernel: OOM killer enabled.
 3月 13 18:33:28 tejo kernel: Restarting tasks ... done.
 3月 13 18:33:28 tejo kernel: PM: suspend exit
 3月 13 18:33:28 tejo systemd-sleep[9712]: System resumed.
```
