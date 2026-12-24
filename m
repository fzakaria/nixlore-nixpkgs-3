From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [26.11] libgit2_2: init at 2.0.0; radicle-node{,-unstable}: 1.10.3 -> 1.11.0
Date: Thu, 24 Dec 2026 02:36:31 +0000
Message-ID: <606708.c8017808451@nixpkgs.nixlore.dev>
In-Reply-To: <606708@nixpkgs.nixlore.dev>
References: <606708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606708#issuecomment-8017808451
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 606708 --tests`
Commit: [`fe2dfaf0bce065d94af70e8bbac64b694b80d2d8`](https://github.com/NixOS/nixpkgs/commit/fe2dfaf0bce065d94af70e8bbac64b694b80d2d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe2dfaf0bce065d94af70e8bbac64b694b80d2d8..pull/606708/head))
Merge: [`cb39e5f78b47713eac05add3392e5d039a1b72c4`](https://github.com/NixOS/nixpkgs/commit/cb39e5f78b47713eac05add3392e5d039a1b72c4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/51467932934/attempts/1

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
  /nix/store/mb66v37ns57f5jg9bf9lri0qklb4vcd4-libgit2-2.0.0-lib \
  /nix/store/pil7dn2hahasqz5jadpij04mzapvnf5d-radicle-job-0.6.0 \
  /nix/store/26hkzv5xlsibq22z0rk2j70wqwg3da5m-radicle-node-basic-test \
  /nix/store/g13ni04iip7imbykbsizqvn55wbg9izl-libgit2-2.0.0-dev \
  /nix/store/9mrcp9639z5vdygbwbabxmk1dq2rwbqv-libgit2-2.0.0 \
  /nix/store/knzslpkg1kfxq5zp3rjah57szxi6d0pm-radicle-native-ci-0.14.0 \
  /nix/store/spc837v8a5rc2zrl7yi068nd5fik30mr-vm-test-run-radicle \
  /nix/store/37c4afq6872yjh5hpalbplfyr0shzn0h-radicle-node-1.11.0 \
  /nix/store/5c3dwzpvgs2ykkv1rmh75qhp21d6bgiq-vm-test-run-radicle-ci-broker \
  /nix/store/lsmjxp9zxyy532i5c9ayac3bn70i2zvv-radicle-desktop-0.20.0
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
  /nix/store/bsh7aam73krrsrpak68j8lhvy3rv6nrh-libgit2-2.0.0-dev \
  /nix/store/3c4h34l9aismyxbfvy9ildlaikig0j9d-radicle-job-0.6.0 \
  /nix/store/qnykri0fdzm61r3f76lr5hg0p1ka9ww5-libgit2-2.0.0 \
  /nix/store/yjksky21szdrj5a5w12rkpcg4claqdw4-radicle-desktop-0.20.0 \
  /nix/store/fmc160raadwgg3dsz2535w754bv3v3px-radicle-node-basic-test \
  /nix/store/n1sc2d8jwzb6hjy11q6czhisq07cvwdg-radicle-native-ci-0.14.0 \
  /nix/store/53pzzjsbbzh0glk5zrcxz71fpxxcaxn0-libgit2-2.0.0-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9jgv84zbm51zlikqn0h3g6qy3k98xnk0-radicle-ci-broker-0.32.1 \
  /nix/store/z8q3cfzr0fap2hpsnkn22ggcgmbq8scm-libgit2-2.0.0 \
  /nix/store/8axwjdkdpd0piwilphg8zzq11icyny4f-radicle-native-ci-0.14.0 \
  /nix/store/p6rfhgadfbaxmns7kzdbhf5qmqigxjsp-libgit2-2.0.0-dev \
  /nix/store/xirgj7ndqfl5ri9m3ak63y220hgixirc-radicle-node-1.11.0 \
  /nix/store/j5n24fqz73vkssjxxi0m1w25gyzkxicp-radicle-job-0.6.0 \
  /nix/store/fs4sygggzdl96jl166j8lc2gsxq8jv78-radicle-node-basic-test \
  /nix/store/xyz5n7myijd22wbnxcagiqfk0b6f4cyi-radicle-desktop-0.20.0 \
  /nix/store/4whxfiw16r59ba1ygx1xq1p7x9q2j2c0-libgit2-2.0.0-lib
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
- nixos-install-tools.tests.nixos-tests.btrfsSubvolDefault
- nixos-install-tools.tests.nixos-tests.btrfsSimple
- nixos-install-tools.tests.nixos-tests.btrfsSubvolEscape
- nixos-install-tools.tests.nixos-tests.btrfsSubvols
- nixos-install-tools.tests.nixos-tests.clevisBcachefsFallback
- nixos-install-tools.tests.nixos-tests.clevisLuks
- nixos-install-tools.tests.nixos-tests.clevisBcachefs
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpass
- nixos-install-tools.tests.nixos-tests.clevisLuksAskpassFallback
- nixos-install-tools.tests.nixos-tests.clevisLuksFallback
- nixos-install-tools.tests.nixos-tests.clevisZfs
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDataset
- nixos-install-tools.tests.nixos-tests.clevisZfsFallback
- nixos-install-tools.tests.nixos-tests.encryptedFSWithKeyfile
- nixos-install-tools.tests.nixos-tests.clevisZfsParentDatasetFallback
- nixos-install-tools.tests.nixos-tests.fullDiskEncryption
- nixos-install-tools.tests.nixos-tests.gptAutoRoot
- nixos-install-tools.tests.nixos-tests.grubCryptodiskLegacyBios
- nixos-install-tools.tests.nixos-tests.luksroot
- nixos-install-tools.tests.nixos-tests.luksroot-format1
- nixos-install-tools.tests.nixos-tests.luksroot-format2
- nixos-install-tools.tests.nixos-tests.lvm
- nixos-install-tools.tests.nixos-tests.separateBootFat
- nixos-install-tools.tests.nixos-tests.separateBoot
- nixos-install-tools.tests.nixos-tests.separateBootZfs
- nixos-install-tools.tests.nixos-tests.simple
- nixos-install-tools.tests.nixos-tests.simpleLabels
- nixos-install-tools.tests.nixos-tests.simpleProvided
- nixos-install-tools.tests.nixos-tests.simpleSpecialised
- nixos-install-tools.tests.nixos-tests.simpleUefiGrub
- nixos-install-tools.tests.nixos-tests.simpleUefiGrubSpecialisation
- nixos-install-tools.tests.nixos-tests.simpleUefiSystemdBoot
- nixos-install-tools.tests.nixos-tests.switchToFlake
- nixos-install-tools.tests.nixos-tests.stratisRoot
- nixos-install-tools.tests.nixos-tests.swraid
- tests.nixos-functions.nixos-test
- nixos-install-tools.tests.nixos-tests.zfsroot
:white_check_mark: 3 tests built:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
:white_check_mark: 6 packages built:

- libgit2_2
- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-node (radicle-node-unstable)
- radicle-native-ci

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
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 6 packages built:

- libgit2_2
- radicle-ci-broker
- radicle-job
- radicle-node (radicle-node-unstable)
- radicle-desktop
- radicle-native-ci
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 6 packages built:

- libgit2_2
- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
:grey_question: 3 packages not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
