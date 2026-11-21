From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Sat, 21 Nov 2026 06:59:41 +0000
Message-ID: <584013.c7058962646@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013#issuecomment-7058962646
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121065941.dxt8z136FYWsMI4xdqCmhNNrFpBC2iawYlqL18wdt2o@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 584013`
Commit: [`4cf00b5264a3a0a07ed14fe36615523458ec845a`](https://github.com/NixOS/nixpkgs/commit/4cf00b5264a3a0a07ed14fe36615523458ec845a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cf00b5264a3a0a07ed14fe36615523458ec845a..pull/584013/head))
Merge: [`392d2350a9f4138388b62a9a84d3e8b7728c387e`](https://github.com/NixOS/nixpkgs/commit/392d2350a9f4138388b62a9a84d3e8b7728c387e)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/44876700334/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/76j268w0i49nz2k6n202ngg8zh5gfrcr-anytype-cli-0.5.2 \
  /nix/store/p9ync6glh66vqwaamlyz3xlnjdzwrk3p-tantivy-go-1.0.6 \
  /nix/store/gnpnx7xjcc2g5zn1bvbhjq97h8bhp43n-anytype-0.57.7 \
  /nix/store/xxva70rxnbk271fnl4mgbxd8zm9pp8sl-anytype-heart-0.51.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dk5xx7n99hvrm83wqm2m5yzl1c2vy882-anytype-heart-0.51.7 \
  /nix/store/w77sd8l19mqwkv76rppg2fmnszaq0abl-tantivy-go-1.0.6 \
  /nix/store/91bsrc4nc9y06591azf3x36vrpfgvh7n-anytype-cli-0.5.2 \
  /nix/store/38809sm4dybdlj3dcmakk8b20qv3pd9f-anytype-0.57.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4r92s5hvfh96zcg2v0d7jmi9qnq0y1v6-tantivy-go-1.0.6
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- anytype-cli
- tantivy-go
- anytype-heart
- anytype

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- anytype-cli
- tantivy-go
- anytype-heart
- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- anytype-cli
:white_check_mark: 1 package built:

- tantivy-go
