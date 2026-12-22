From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seabird: enable structuredAttrs
Date: Tue, 22 Dec 2026 23:24:00 +0000
Message-ID: <606167.c7971675956@nixpkgs.nixlore.dev>
In-Reply-To: <606167@nixpkgs.nixlore.dev>
References: <606167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606167#issuecomment-7971675956
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 606167 --tests`
Commit: [`ab16b0788b115fd68699f25391e2214969ab74c7`](https://github.com/NixOS/nixpkgs/commit/ab16b0788b115fd68699f25391e2214969ab74c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab16b0788b115fd68699f25391e2214969ab74c7..pull/606167/head))
Merge: [`48be8685b18b7e7853bde74939670eb7fc9f0d90`](https://github.com/NixOS/nixpkgs/commit/48be8685b18b7e7853bde74939670eb7fc9f0d90)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/51193463615/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/1zywyv90hl26n1m3wfhzkjpy8hz4lg5q-seabird-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/kbcnggasvavsjwj1icp52p0i55zlzklw-seabird-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/kxv1smpmsx38blnazy9a46zgh5rnm7v9-seabird-0.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- seabird

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- seabird

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- seabird
