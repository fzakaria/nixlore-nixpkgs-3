From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node{,-unstable}: 1.10.3 -> 1.11.0
Date: Wed, 23 Dec 2026 20:46:42 +0000
Message-ID: <606577.c8008249529@nixpkgs.nixlore.dev>
In-Reply-To: <606577@nixpkgs.nixlore.dev>
References: <606577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606577#issuecomment-8008249529
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 606577 --tests`
Commit: [`2b578ff96a08dc8ddc934d2dad0e625ab3b60edf`](https://github.com/NixOS/nixpkgs/commit/2b578ff96a08dc8ddc934d2dad0e625ab3b60edf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b578ff96a08dc8ddc934d2dad0e625ab3b60edf..pull/606577/head))
Merge: [`baaff9ced6eacf7127906ff4c5e355e1e0b291e4`](https://github.com/NixOS/nixpkgs/commit/baaff9ced6eacf7127906ff4c5e355e1e0b291e4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/51418626501/attempts/1

Download packages from cache:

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
:x: 8 packages failed to build:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-desktop
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
:white_check_mark: 5 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-desktop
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
