From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Thu, 03 Dec 2026 16:41:31 +0000
Message-ID: <584562.c7385275430@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7385275430
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203164131.sJocDDuR2Imbzvz7OHi8sCMWGiYcmVMuMj_nV73U8vk@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 584562`
Commit: [`6dda26069c76b70a96f7b1460cecb3749e95c629`](https://github.com/NixOS/nixpkgs/commit/6dda26069c76b70a96f7b1460cecb3749e95c629) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6dda26069c76b70a96f7b1460cecb3749e95c629..pull/584562/head))
Merge: [`a3476fd388fc49fbfdd6d2a19f43fb361ee318c6`](https://github.com/NixOS/nixpkgs/commit/a3476fd388fc49fbfdd6d2a19f43fb361ee318c6)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/47132789736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/qax5yf6f5hr39sxbg6ppy5rhmr1ss6b3-ladybird-2026.49.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/4nb02j3fxawj8w0mlywcfi5yvipfj464-ladybird-2026.49.0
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
:x: 1 package failed to build:

- ladybird
