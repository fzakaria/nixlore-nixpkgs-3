From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.2
Date: Thu, 17 Dec 2026 17:51:27 +0000
Message-ID: <584562.c7815272651@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7815272651
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217175127.-6h5ED_vEiUJcPkygTGpI8XPqgaphL9LGp4R5ATlrzU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 584562 --tests`
Commit: [`47000bea9b2bfe04c6cc25914fe69551ce0ba8bb`](https://github.com/NixOS/nixpkgs/commit/47000bea9b2bfe04c6cc25914fe69551ce0ba8bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47000bea9b2bfe04c6cc25914fe69551ce0ba8bb..pull/584562/head))
Merge: [`2770b6d834af37aa20e6578368d264fb729acd52`](https://github.com/NixOS/nixpkgs/commit/2770b6d834af37aa20e6578368d264fb729acd52)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50103262003/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/b5jhnqsdqqsrv3knfja60cz1g7q11pdn-vm-test-run-ladybird \
  /nix/store/174qqfimbdp5srm9bclh1a0bw53n10dw-ladybird-2026.51.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/7cam5blycbd2df510i1hx4j7xy0pcx63-ladybird-2026.51.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/xbm3ay0fav4wiidiwz9s4k2n5qzxlcls-ladybird-2026.51.1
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
