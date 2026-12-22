From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onmetal-image: enable structuredAttrs
Date: Tue, 22 Dec 2026 23:10:54 +0000
Message-ID: <606166.c7971314899@nixpkgs.nixlore.dev>
In-Reply-To: <606166@nixpkgs.nixlore.dev>
References: <606166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606166#issuecomment-7971314899
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 606166 --tests`
Commit: [`5eedc74dfe0f64d285ad087f60cb6fc7462f4d64`](https://github.com/NixOS/nixpkgs/commit/5eedc74dfe0f64d285ad087f60cb6fc7462f4d64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5eedc74dfe0f64d285ad087f60cb6fc7462f4d64..pull/606166/head))
Merge: [`1b35a145d1a40ac2731f6058f8fcbfb721c8f54d`](https://github.com/NixOS/nixpkgs/commit/1b35a145d1a40ac2731f6058f8fcbfb721c8f54d)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/51193385155/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/f9xr8x845nyc39cjp5b6yw4a7mmnsqbm-onmetal-image-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/wysljrsid7iwr2k61ahqqyvrlp709i6x-onmetal-image-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/rcalq87p91iwljz7dfcrgbsr6j6sdch8-onmetal-image-0.1.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- onmetal-image

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- onmetal-image

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- onmetal-image
