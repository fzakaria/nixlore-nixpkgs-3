From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Virtualbox: 7.2.22 -> 7.2.24
Date: Wed, 16 Dec 2026 12:36:10 +0000
Message-ID: <603167.c7770848254@nixpkgs.nixlore.dev>
In-Reply-To: <603167@nixpkgs.nixlore.dev>
References: <603167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603167#issuecomment-7770848254
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603167 --tests`
Commit: `9739ae0761edeb38d0088a9f0ce331e28a6cfa2b`

---
### `x86_64-linux`

  ⏩ 30 packages marked as broken and skipped:

- virtualbox.tests.headless
- virtualbox.tests.host-usb-permissions
- virtualbox.tests.net-hostonlyif
- virtualbox.tests.simple-cli
- virtualbox.tests.simple-gui
- virtualbox.tests.systemd-detect-virt
- virtualboxHardened.tests.headless
- virtualboxHardened.tests.host-usb-permissions
- virtualboxHardened.tests.net-hostonlyif
- virtualboxHardened.tests.simple-cli
- virtualboxHardened.tests.simple-gui
- virtualboxHeadless.tests.headless
- virtualboxHardened.tests.systemd-detect-virt
- virtualboxHeadless.tests.net-hostonlyif
- virtualboxHeadless.tests.simple-cli
- virtualboxHeadless.tests.host-usb-permissions
- virtualboxHeadless.tests.systemd-detect-virt
- virtualboxHeadless.tests.simple-gui
- virtualboxKvm.tests.host-usb-permissions
- virtualboxKvm.tests.headless
- virtualboxKvm.tests.simple-cli
- virtualboxKvm.tests.net-hostonlyif
- virtualboxKvm.tests.simple-gui
- virtualboxKvm.tests.systemd-detect-virt
- virtualboxWithExtpack.tests.headless
- virtualboxWithExtpack.tests.host-usb-permissions
- virtualboxWithExtpack.tests.net-hostonlyif
- virtualboxWithExtpack.tests.simple-cli
- virtualboxWithExtpack.tests.simple-gui
- virtualboxWithExtpack.tests.systemd-detect-virt

  ✅ 22 packages built:

- linuxKernel.packages.linux_6_1.virtualboxGuestAdditions
- linuxPackages.virtualboxGuestAdditions (linuxKernel.packages.linux_6_18.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_12.virtualboxGuestAdditions
- linuxKernel.packages.linux_6_6.virtualboxGuestAdditions
- linuxPackages_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_7_3.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_1.virtualbox
- linuxPackages_xanmod.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod.virtualboxGuestAdditions)
- linuxKernel.packages.linux_6_12.virtualbox
- linuxPackages_xanmod_latest.virtualbox (linuxKernel.packages.linux_xanmod_latest.virtualbox, linuxPackages_xanmod_stable.virtualbox)
- linuxPackages.virtualbox (linuxKernel.packages.linux_6_18.virtualbox)
- linuxPackages_xanmod_latest.virtualboxGuestAdditions (linuxKernel.packages.linux_xanmod_latest.virtualboxGuestAdditions, linuxPackages_xanmod_stable.virtualboxGuestAdditions)
- linuxPackages_zen.virtualbox (linuxKernel.packages.linux_zen.virtualbox)
- linuxKernel.packages.linux_6_6.virtualbox
- linuxPackages_latest.virtualbox (linuxKernel.packages.linux_7_3.virtualbox)
- linuxPackages_zen.virtualboxGuestAdditions (linuxKernel.packages.linux_zen.virtualboxGuestAdditions)
- virtualbox
- virtualboxExtpack
- virtualboxHardened
- linuxPackages_xanmod.virtualbox (linuxKernel.packages.linux_xanmod.virtualbox)
- virtualboxHeadless
- virtualboxKvm
- virtualboxWithExtpack
