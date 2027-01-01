From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.11.0 -> 1.12.0; radicle-node-unstable: 1.12.0-rc.4 -> 1.12.0
Date: Fri, 01 Jan 2027 15:35:46 +0000
Message-ID: <609577.c8284482418@nixpkgs.nixlore.dev>
In-Reply-To: <609577@nixpkgs.nixlore.dev>
References: <609577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609577#issuecomment-8284482418
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`96e27a6`](https://github.com/Defelo/nixpkgs-review-gha/commit/96e27a65e223c7ce048d8ea1156ec8ea1176c1ad))

Command: `nixpkgs-review pr 609577 --tests`
Commit: [`b279294ac6571390c5e3299cb492c1210cf4a9f0`](https://github.com/NixOS/nixpkgs/commit/b279294ac6571390c5e3299cb492c1210cf4a9f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b279294ac6571390c5e3299cb492c1210cf4a9f0..pull/609577/head))
Merge: [`7475f45fa24cb0203a7d5d02e743dcab937ade07`](https://github.com/NixOS/nixpkgs/commit/7475f45fa24cb0203a7d5d02e743dcab937ade07)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/53153796977/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gxs7fpq9q30mljw1vly1lgpdihvgfv52-radicle-node-1.12.0 \
  /nix/store/srf1k7n1d6wls4bzg3g2mgk35a02y0jz-vm-test-run-radicle-ci-broker \
  /nix/store/9gp496qb2fl9rwkpwrvzb47hrgzp508v-radicle-desktop-0.21.0 \
  /nix/store/vgv4xiqmap75238bm5nchld1gj26k3sl-vm-test-run-radicle \
  /nix/store/xcydiqn55y9sfq7gwn3cb2s71xp1aiwx-radicle-ci-broker-0.32.1 \
  /nix/store/kll0w7k8mnl8wrg44x51jlmhvb1ylgr4-radicle-job-0.6.0 \
  /nix/store/yyq28dja0n4zs1dwx7lasdzbppm804dc-radicle-node-basic-test \
  /nix/store/cszw2ccq7n6zjamzgvl0mgsgj08lmymx-radicle-native-ci-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dzwpcd475hvb2a0slslz3y949k3r1irp-radicle-node-1.12.0 \
  /nix/store/dcx8sibmp3xdd42cfh8r0nadiv3q635x-radicle-ci-broker-0.32.1 \
  /nix/store/gvc9jw4wh6v5v0vr1mb24qg4f8s2zzni-radicle-job-0.6.0 \
  /nix/store/fwvsijb10mhs5pdajn57z898ry25w9di-radicle-desktop-0.21.0 \
  /nix/store/5njbm1p3nyv698a4kg9rg66j2klg7aj5-radicle-node-basic-test \
  /nix/store/l7kw0rkmh6k3rjbxmhny2i39dq3wqlml-radicle-native-ci-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rwqlby9v13g9dcxqcxv5r4bdhpxpawqy-radicle-ci-broker-0.32.1 \
  /nix/store/bpnbsi5aa9b1x6bk1pi44y2yfhl81xvs-radicle-native-ci-0.14.0 \
  /nix/store/4bgzhrhzlzsngmsdl4lw5j14nf8iy2kp-radicle-node-1.12.0 \
  /nix/store/dmrdfvvhj6lq0j88c694yc8rcf9yqvsw-radicle-job-0.6.0 \
  /nix/store/b3424g6bi4nxaql156yd911ii8f7lgq3-radicle-node-basic-test \
  /nix/store/483dcxd3cv9ma9lns4zs1vijkdzrkzbb-radicle-desktop-0.21.0
```
---
### `x86_64-linux`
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
