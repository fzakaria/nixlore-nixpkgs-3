From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.11.0 -> 1.12.0-rc.4
Date: Tue, 29 Dec 2026 16:05:46 +0000
Message-ID: <608935.c8191584739@nixpkgs.nixlore.dev>
In-Reply-To: <608935@nixpkgs.nixlore.dev>
References: <608935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608935#issuecomment-8191584739
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608935 --tests`
Commit: [`ef99ea303e584c7edbcf4cf9a1c54d76994c315e`](https://github.com/NixOS/nixpkgs/commit/ef99ea303e584c7edbcf4cf9a1c54d76994c315e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef99ea303e584c7edbcf4cf9a1c54d76994c315e..pull/608935/head))
Merge: [`db1f790d2e817524b493659c937c9d326b027109`](https://github.com/NixOS/nixpkgs/commit/db1f790d2e817524b493659c937c9d326b027109)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52548368872/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/69akgc9hhl51bzhfvdzq54zn3nj05qm4-radicle-node-1.12.0-rc.4 \
  /nix/store/zdvpjyqmnp9l0m6h20r5wwvz5hs8xm4l-vm-test-run-radicle-ci-broker \
  /nix/store/7bzkljfs4b192kmabvv3s1ynxb6yzd06-vm-test-run-radicle \
  /nix/store/2xq0pdcffybil906kwnwm6jmjx5wv74r-radicle-node-basic-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6iris1lqkzcxq07gwad82x2v0shggk4m-radicle-node-basic-test \
  /nix/store/3g3k8ngd1g0mcz9pwc8phd66zx4ax9pj-radicle-node-1.12.0-rc.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4h9cziiwmx10a5wqxgz9zsgqnja3pnm4-radicle-node-1.12.0-rc.4 \
  /nix/store/3myifyj0b050gcdl3krzlmsjklq2lkxa-radicle-node-basic-test
```
---
### `x86_64-linux`
:white_check_mark: 3 tests built:

- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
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
