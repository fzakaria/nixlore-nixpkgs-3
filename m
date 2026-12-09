From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Wed, 09 Dec 2026 11:21:57 +0000
Message-ID: <584562.c7549349460@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7549349460
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209112157.S6PE6sKSPQZ8RdTmc7xzRh2IbVYumO5PC7bEjqZ51ZA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 584562`
Commit: [`42c6c52415cb65b7dbd3f5d59c4dd64ea0f91144`](https://github.com/NixOS/nixpkgs/commit/42c6c52415cb65b7dbd3f5d59c4dd64ea0f91144) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42c6c52415cb65b7dbd3f5d59c4dd64ea0f91144..pull/584562/head))
Merge: [`4ff10f285488f98c5b2cf32220e796d7783d47d4`](https://github.com/NixOS/nixpkgs/commit/4ff10f285488f98c5b2cf32220e796d7783d47d4)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/48276355082/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/w5p2jkmadv2w2af7cjzj5bb49s5f4z87-ladybird-2026.50.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/bqr6zmhgybdmc12m9fj9qms2h1xccdg1-ladybird-2026.50.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/d6lmnd4x5y9nngap4dqklq4am7c37a52-ladybird-2026.50.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ladybird

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ladybird

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ladybird
