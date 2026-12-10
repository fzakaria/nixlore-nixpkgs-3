From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webdav: 5.18.0 -> 6.0.0, add nixos test
Date: Thu, 10 Dec 2026 19:06:45 +0000
Message-ID: <600119.c7597276384@nixpkgs.nixlore.dev>
In-Reply-To: <600119@nixpkgs.nixlore.dev>
References: <600119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600119#issuecomment-7597276384
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210190645.4pO_UJL-w3Beh2z8Ep5o16cWvoLrEq5edLTIxnntJjM@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600119 --tests`
Commit: `124af9d12e99dfc39881bcafae4f0d840b54e8e7`

---
### `x86_64-linux`

  ⏩ 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr

  ⏩ 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.zfsroot

  ✅ 1 test built:

- webdav.tests.nixos

  ✅ 1 package built:

- webdav
