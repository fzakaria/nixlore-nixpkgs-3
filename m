From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Fri, 18 Dec 2026 02:23:05 +0000
Message-ID: <601905.c7828005112@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#issuecomment-7828005112
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f5aa256b45bd42e8cf274b8d58598437aab71803 → 510bbf1c91a994702de33f2fb0402ae9bec0a9f6

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base f5aa256b45bd42e8cf274b8d58598437aab71803 --head 769f2ab92916da6447ebc1c8568d247cf60b6dc9 --patch 769f2ab92916da6447ebc1c8568d247cf60b6dc9...510bbf1c91a994702de33f2fb0402ae9bec0a9f6
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ❌ · 14 packages (1 unique)
- `bcachefs-tools.tests.bcachefsEncryptedRcKernel` = `linuxPackages.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxPackages_zen.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxPackages_latest.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxPackages_xanmod.bcachefs.tests.bcachefsEncryptedRcKernel` = `nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel` = `linuxPackages_xanmod_latest.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxPackages_xanmod_stable.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxKernel.packages.linux_7_3.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxKernel.packages.linux_zen.bcachefs.te
sts.bcachefsEncryptedRcKernel` = `linuxKernel.packages.linux_6_18.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxKernel.packages.linux_xanmod.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxKernel.packages.linux_xanmod_latest.bcachefs.tests.bcachefsEncryptedRcKernel` = `linuxKernel.packages.linux_xanmod_stable.bcachefs.tests.bcachefsEncryptedRcKernel`

❌ → ❌ · 28 packages (2 unique)
- `bcachefs-tools.tests.bcachefsEncryptedLatestKernel` = `linuxPackages.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxPackages_zen.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxPackages_latest.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxPackages_xanmod.bcachefs.tests.bcachefsEncryptedLatestKernel` = `nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel` = `linuxPackages_xanmod_latest.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxPackages_xanmod_stable.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxKernel.packages.linux_7_3.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxK
ernel.packages.linux_zen.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxKernel.packages.linux_6_18.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxKernel.packages.linux_xanmod.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxKernel.packages.linux_xanmod_latest.bcachefs.tests.bcachefsEncryptedLatestKernel` = `linuxKernel.packages.linux_xanmod_stable.bcachefs.tests.bcachefsEncryptedLatestKernel`
- `bcachefs-tools.tests.bcachefsEncrypted` = `linuxPackages.bcachefs.tests.bcachefsEncrypted` = `linuxPackages_zen.bcachefs.tests.bcachefsEncrypted` = `linuxPackages_latest.bcachefs.tests.bcachefsEncrypted` = `linuxPackages_xanmod.bcachefs.tests.bcachefsEncrypted` = `nixos-install-tools.tests.nixos-tests.bcachefsEncrypted` = `linuxPackages_xanmod_latest.bcachefs.tests.bcachefsEncrypted` = `linuxPackages_xanmod_stable.bcachefs.tests.bcachefsEncrypted` = `linuxKernel.packages.linux_7_3.bcachefs.tests.bcachefsEncrypted` = `linuxKernel.packages.linux_zen.bcachefs.tests.bcachefsEncrypted` = `linuxKernel.packages.linux_6_18.bcachefs.tests
.bcachefsEncrypted` = `linuxKernel.packages.linux_xanmod.bcachefs.tests.bcachefsEncrypted` = `linuxKernel.packages.linux_xanmod_latest.bcachefs.tests.bcachefsEncrypted` = `linuxKernel.packages.linux_xanmod_stable.bcachefs.tests.bcachefsEncrypted`

✅ → ✅ · 105 packages (58 unique)
- `bcachefs-tools.tests.bcachefsMulti` = `linuxPackages.bcachefs.tests.bcachefsMulti` = `linuxPackages_zen.bcachefs.tests.bcachefsMulti` = `linuxPackages_latest.bcachefs.tests.bcachefsMulti` = `linuxPackages_xanmod.bcachefs.tests.bcachefsMulti` = `nixos-install-tools.tests.nixos-tests.bcachefsMulti` = `linuxPackages_xanmod_latest.bcachefs.tests.bcachefsMulti` = `linuxPackages_xanmod_stable.bcachefs.tests.bcachefsMulti` = `linuxKernel.packages.linux_7_3.bcachefs.tests.bcachefsMulti` = `linuxKernel.packages.linux_zen.bcachefs.tests.bcachefsMulti` = `linuxKernel.packages.linux_6_18.bcachefs.tests.bcachefsMulti` = `linuxKernel.packages.
linux_xanmod.bcachefs.tests.bcachefsMulti` = `linuxKernel.packages.linux_xanmod_latest.bcachefs.tests.bcachefsMulti` = `linuxKernel.packages.linux_xanmod_stable.bcachefs.tests.bcachefsMulti`
- `bcachefs-tools.tests.bcachefsSimple` = `linuxPackages.bcachefs.tests.bcachefsSimple` = `linuxPackages_zen.bcachefs.tests.bcachefsSimple` = `linuxPackages_latest.bcachefs.tests.bcachefsSimple` = `linuxPackages_xanmod.bcachefs.tests.bcachefsSimple` = `nixos-install-tools.tests.nixos-tests.bcachefsSimple` = `linuxPackages_xanmod_latest.bcachefs.tests.bcachefsSimple` = `linuxPackages_xanmod_stable.bcachefs.tests.bcachefsSimple` = `linuxKernel.packages.linux_7_3.bcachefs.tests.bcachefsSimple` = `linuxKernel.packages.linux_zen.bcachefs.tests.bcachefsSimple` = `linuxKernel.packages.linux_6_18.bcachefs.tests.bcachefsSimple` = `linuxKerne
l.packages.linux_xanmod.bcachefs.tests.bcachefsSimple` = `linuxKernel.packages.linux_xanmod_latest.bcachefs.tests.bcachefsSimple` = `linuxKernel.packages.linux_xanmod_stable.bcachefs.tests.bcachefsSimple`
- `bcachefs-tools.tests.smoke-test` = `linuxPackages.bcachefs.tests.smoke-test` = `linuxPackages_zen.bcachefs.tests.smoke-test` = `linuxPackages_latest.bcachefs.tests.smoke-test` = `linuxPackages_xanmod.bcachefs.tests.smoke-test` = `linuxPackages_xanmod_latest.bcachefs.tests.smoke-test` = `linuxPackages_xanmod_stable.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_7_3.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_zen.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_6_18.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_xanmod.bcachefs.tests.smoke-test` = `linuxKernel.packages.linux_xanmod_latest.bc
achefs.tests.smoke-test` = `linuxKernel.packages.linux_xanmod_stable.bcachefs.tests.smoke-test`
- `bcachefs-tools`
- `calamares-nixos` = `calamares.tests.calamares-nixos`
- `calamares`
- `gparted-full`
- `kdePackages.kpmcore`
- `kdePackages.partitionmanager`
- `linuxPackages.bcachefs` = `linuxKernel.packages.linux_6_18.bcachefs`
- `linuxPackages_latest.bcachefs` = `linuxKernel.packages.linux_7_3.bcachefs`
- `linuxPackages_xanmod.bcachefs` = `linuxKernel.packages.linux_xanmod.bcachefs`
- `linuxPackages_xanmod_latest.bcachefs` = `linuxPackages_xanmod_stable.bcachefs` = `linuxKernel.packages.linux_xanmod_latest.bcachefs` = `linuxKernel.packages.linux_xanmod_stable.bcachefs`
- `linuxPackages_zen.bcachefs` = `linuxKernel.packages.linux_zen.bcachefs`
- `nixos-install-tools.tests.nixos-install-help`
- `nixos-install-tools.tests.nixos-tests.bcache`
- `nixos-install-tools.tests.nixos-tests.btrfsSimple`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape`
- `nixos-install-tools.tests.nixos-tests.btrfsSubvols`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisBcachefs`
- `nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuksAskpass`
- `nixos-install-tools.tests.nixos-tests.clevisLuksFallback`
- `nixos-install-tools.tests.nixos-tests.clevisLuks`
- `nixos-install-tools.tests.nixos-tests.clevisZfsFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback`
- `nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset`
- `nixos-install-tools.tests.nixos-tests.clevisZfs`
- `nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile`
- `nixos-install-tools.tests.nixos-tests.fullDiskEncryption`
- `nixos-install-tools.tests.nixos-tests.gptAutoRoot`
- `nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios`
- `nixos-install-tools.tests.nixos-tests.luksroot-format1`
- `nixos-install-tools.tests.nixos-tests.luksroot-format2`
- `nixos-install-tools.tests.nixos-tests.luksroot`
- `nixos-install-tools.tests.nixos-tests.lvm`
- `nixos-install-tools.tests.nixos-tests.separateBootFat`
- `nixos-install-tools.tests.nixos-tests.separateBootZfs`
- `nixos-install-tools.tests.nixos-tests.separateBoot`
- `nixos-install-tools.tests.nixos-tests.simpleLabels`
- `nixos-install-tools.tests.nixos-tests.simpleProvided`
- `nixos-install-tools.tests.nixos-tests.simpleSpecialised`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation`
- `nixos-install-tools.tests.nixos-tests.simpleUefiGrub`
- `nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot`
- `nixos-install-tools.tests.nixos-tests.simple`
- `nixos-install-tools.tests.nixos-tests.stratisRoot`
- `nixos-install-tools.tests.nixos-tests.switchToFlake`
- `nixos-install-tools.tests.nixos-tests.swraid`
- `nixos-install-tools.tests.nixos-tests.zfsroot`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`
- `tests.testers.lycheeLinkCheck.network`
- `tests.testers.nixosTest-example`
- `tests.testers.runNixOSTest-example` = `tests.testers.runNixOSTest-extendNixOS`
- `tests.trivial-builders.references`
