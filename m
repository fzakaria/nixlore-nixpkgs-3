From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.3.0 -> 1.3.1
Date: Wed, 23 Dec 2026 16:15:22 +0000
Message-ID: <606532.c7999829404@nixpkgs.nixlore.dev>
In-Reply-To: <606532@nixpkgs.nixlore.dev>
References: <606532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606532#issuecomment-7999829404
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 606532`
Commit: [`173744029e6521877669fb3454c010718997177b`](https://github.com/NixOS/nixpkgs/commit/173744029e6521877669fb3454c010718997177b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/173744029e6521877669fb3454c010718997177b..pull/606532/head))
Merge: [`2fcb7b6bf65e3bf7186cac602e53a641d0510f26`](https://github.com/NixOS/nixpkgs/commit/2fcb7b6bf65e3bf7186cac602e53a641d0510f26)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/51376969160/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/mhapi6z29dwvy1hxknalyd18w4vcf81d-desync-1.3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/cba3hbzdazrp87kbd3iw0207r2j3m0c4-desync-1.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/lrq6sf8bw76qklv7y9hw2s2d0izrlawp-desync-1.3.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- desync
