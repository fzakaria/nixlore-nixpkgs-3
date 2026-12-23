From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.3 -> 1.11.0
Date: Wed, 23 Dec 2026 22:45:11 +0000
Message-ID: <606577.c8011766337@nixpkgs.nixlore.dev>
In-Reply-To: <606577@nixpkgs.nixlore.dev>
References: <606577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606577#issuecomment-8011766337
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 606577 --tests`
Commit: [`f5dda711feb03e6d6608dd477222893a1d2e04e1`](https://github.com/NixOS/nixpkgs/commit/f5dda711feb03e6d6608dd477222893a1d2e04e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5dda711feb03e6d6608dd477222893a1d2e04e1..pull/606577/head))
Merge: [`2b1e5cf28f1bbf27fe4c5348d06f72ff08e67f95`](https://github.com/NixOS/nixpkgs/commit/2b1e5cf28f1bbf27fe4c5348d06f72ff08e67f95)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/51454418975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ah5b8jsdg3wx4lg2smb6yb396qrs8w4p-radicle-ci-broker-0.32.1 \
  /nix/store/pil7dn2hahasqz5jadpij04mzapvnf5d-radicle-job-0.6.0 \
  /nix/store/26hkzv5xlsibq22z0rk2j70wqwg3da5m-radicle-node-basic-test \
  /nix/store/knzslpkg1kfxq5zp3rjah57szxi6d0pm-radicle-native-ci-0.14.0 \
  /nix/store/qx8m3fjkwckfizzii478bhbvbxjbyvpa-vm-test-run-radicle \
  /nix/store/37c4afq6872yjh5hpalbplfyr0shzn0h-radicle-node-1.11.0 \
  /nix/store/hf8gkch3fdzbvkjah03998db92qxwfh6-vm-test-run-radicle-ci-broker \
  /nix/store/v1dmmwg21hla3x0ivzbqml1yjz1ck3xs-radicle-desktop-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jd1m2sb983zmkdgj3525nzwvidxd6i5k-radicle-node-1.11.0 \
  /nix/store/awsqphnxkxmshjln9017ffcadqwsxd2g-radicle-ci-broker-0.32.1 \
  /nix/store/3c4h34l9aismyxbfvy9ildlaikig0j9d-radicle-job-0.6.0 \
  /nix/store/n8ngva9py9j173xicbglz21vraiznw6r-radicle-desktop-0.20.0 \
  /nix/store/fmc160raadwgg3dsz2535w754bv3v3px-radicle-node-basic-test \
  /nix/store/n1sc2d8jwzb6hjy11q6czhisq07cvwdg-radicle-native-ci-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6wgrqdd58bwi87yywzz8b5l8ip9g9l55-radicle-ci-broker-0.32.1 \
  /nix/store/xcfgkmrdxs1xfvi6ylcvsr3j6rcb1lni-radicle-native-ci-0.14.0 \
  /nix/store/lnka3v9cwz23ns535f8xq2ch1jybshbg-radicle-node-1.11.0 \
  /nix/store/s2gf1hpn64qyl27flg4jcwqds0mnyjq7-radicle-job-0.6.0 \
  /nix/store/gsgpfpvqhb8wr2bplgfv2hh0z26am406-radicle-node-basic-test \
  /nix/store/j0z6r5ij0a61wkpkqvxpr9kngy4l6nh4-radicle-desktop-0.20.0
```
---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.switchFromByAttrToFlake
- nixos-install-tools.tests.nixos-tests.switchToByAttr
:fast_forward: 45 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.bcachefsEncrypted
- nixos-install-tools.tests.nixos-tests.bcache
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedLatestKernel
- nixos-install-tools.tests.nixos-tests.bcachefsEncryptedRcKernel
- nixos-install-tools.tests.nixos-tests.bcachefsMulti
- nixos-install-tools.tests.nixos-tests.bcachefsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.swraid
- nixos-install-tools.tests.nixos-tests.zfsroot
- tests.nixos-functions.nixos-test
:white_check_mark: 3 tests built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
:white_check_mark: 5 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-desktop

---
### `aarch64-linux`
:fast_forward: 1 package marked as broken and skipped:

- nixos-install-tools.tests.nixos-tests.stratisRoot
:fast_forward: 8 packages blacklisted:

- nixos-install-tools
- nixos-install-tools.tests.nixos-install-help
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- tests.nixos-functions.nixos-test
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 5 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 5 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
:grey_question: 3 packages not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
