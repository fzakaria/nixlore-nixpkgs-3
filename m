From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Sat, 12 Dec 2026 14:08:11 +0000
Message-ID: <584562.c7652987982@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7652987982
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212140811.gD8hBPwC3pDFuTbttElmvfnAtV4Dc6_7B_jWLSrj_qQ@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 584562`
Commit: [`1124834e1d6dd0d2b4f394e1b9488183bf57f4e2`](https://github.com/NixOS/nixpkgs/commit/1124834e1d6dd0d2b4f394e1b9488183bf57f4e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1124834e1d6dd0d2b4f394e1b9488183bf57f4e2..pull/584562/head))
Merge: [`5dfb35ef9521361f434ea5fffd3354fd1a49785e`](https://github.com/NixOS/nixpkgs/commit/5dfb35ef9521361f434ea5fffd3354fd1a49785e)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/48976732791/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/k72a3nbv8l67pk7mr27mrymmpcz2y08r-ladybird-2026.50.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/rcfv4xr91bw9yizsvq54jsix3ghpc034-ladybird-2026.50.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/jgsglmmbd45wvnz4baqbx4jc0v6992dm-ladybird-2026.50.1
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
