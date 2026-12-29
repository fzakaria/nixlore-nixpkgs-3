From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.11.0 -> 1.12.0-rc.4
Date: Tue, 29 Dec 2026 14:49:57 +0000
Message-ID: <608935.c8189367233@nixpkgs.nixlore.dev>
In-Reply-To: <608935@nixpkgs.nixlore.dev>
References: <608935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608935#issuecomment-8189367233
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229144957.0RjawRpODDfOVZODrNpNKCa8iAGasjRxsxW_caT5lLU@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608935 --tests`
Commit: [`6e65182bb953d2b2cfc1032f306d469cead9c5ed`](https://github.com/NixOS/nixpkgs/commit/6e65182bb953d2b2cfc1032f306d469cead9c5ed) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e65182bb953d2b2cfc1032f306d469cead9c5ed..pull/608935/head))
Merge: [`6c1176826842e8a3e9d665edf1a3925b364c92a9`](https://github.com/NixOS/nixpkgs/commit/6c1176826842e8a3e9d665edf1a3925b364c92a9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52534259248/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/95gzjam4c6sysqj8rfw76zidwwxn1ipa-radicle-node-1.12.0-rc.2 \
  /nix/store/g1163lb856h2h1kp6r3w63lzyi40kgpf-radicle-node-basic-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x2mzns28gp9kq916vg9fgkmrk1whmhfd-radicle-node-basic-test \
  /nix/store/3zrn5jpscvjsj18bd1jpxs190j76np6q-radicle-node-1.12.0-rc.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0bvfiw7c1pqic5z3n706jwzvsz38zrah-radicle-node-1.12.0-rc.2 \
  /nix/store/m4mv840ry1b5i3cvds6mkxbhh6v0rx68-radicle-node-basic-test
```
---
### `x86_64-linux`
:x: 2 packages failed to build:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
:white_check_mark: 1 test built:

- radicle-node-unstable.tests.basic
:white_check_mark: 1 package built:

- radicle-node-unstable

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- radicle-node-unstable.tests.basic
:white_check_mark: 1 package built:

- radicle-node-unstable
:grey_question: 2 packages not supported on this runner:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- radicle-node-unstable.tests.basic
:white_check_mark: 1 package built:

- radicle-node-unstable
:grey_question: 2 packages not supported on this runner:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
