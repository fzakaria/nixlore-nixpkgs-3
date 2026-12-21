From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.2
Date: Mon, 21 Dec 2026 13:02:51 +0000
Message-ID: <584562.c7912871085@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7912871085
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 584562 --tests`
Commit: [`d86b8672c45acbac5313adb2173d79a30583d7d3`](https://github.com/NixOS/nixpkgs/commit/d86b8672c45acbac5313adb2173d79a30583d7d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d86b8672c45acbac5313adb2173d79a30583d7d3..pull/584562/head))
Merge: [`1a3c5940ef56327465f06bb4a982b3d2aaabba8a`](https://github.com/NixOS/nixpkgs/commit/1a3c5940ef56327465f06bb4a982b3d2aaabba8a)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50792397566/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/ngq09kv8y060cjrcc5xjs2hgarckizb7-vm-test-run-ladybird \
  /nix/store/yayb3ckb80pzigybid2aklsvmwfd2smk-ladybird-2026.51.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/734vn2ncccsrvxwsnaa8yq4qmv1m9lds-ladybird-2026.51.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/8g4k85p5jzdf1lj0qj4sh1g79wqr8hyc-ladybird-2026.51.2
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- ladybird.tests.nixosTest
:white_check_mark: 1 package built:

- ladybird

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ladybird
:grey_question: 1 package not supported on this runner:

- ladybird.tests.nixosTest

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ladybird
