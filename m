From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aria2-next: init at 3.1.5
Date: Fri, 18 Dec 2026 18:42:14 +0000
Message-ID: <548401.c7849994060@nixpkgs.nixlore.dev>
In-Reply-To: <548401@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401#issuecomment-7849994060
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 548401 --tests`
Commit: [`b46eb72712295579cb2ea225328acae2da0a1125`](https://github.com/NixOS/nixpkgs/commit/b46eb72712295579cb2ea225328acae2da0a1125) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b46eb72712295579cb2ea225328acae2da0a1125..pull/548401/head))
Merge: [`60b2575a52d4dae9484848358f8be26a610ec312`](https://github.com/NixOS/nixpkgs/commit/60b2575a52d4dae9484848358f8be26a610ec312)

Triggered by @ProxyVT (86965169)
Logs: https://github.com/ProxyVT/nixpkgs-review-gha/actions/runs/50358311681/attempts/1

---
### `x86_64-linux`
:fast_forward: 3 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr
:fast_forward: 44 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.swraid
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.zfsroot
:white_check_mark: 1 test built:

- aria2-next.tests.aria2-next
:white_check_mark: 1 package built:

- aria2-next

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot
:fast_forward: 8 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- aria2-next
:grey_question: 1 package not supported on this runner:

- aria2-next.tests.aria2-next
