From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.31.0 -> 0.32.0
Date: Mon, 28 Dec 2026 16:10:34 +0000
Message-ID: <608515.c8156379885@nixpkgs.nixlore.dev>
In-Reply-To: <608515@nixpkgs.nixlore.dev>
References: <608515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608515#issuecomment-8156379885
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608515 --tests`
Commit: [`6ba6ce745f48530f7c8463dd92aa660257767e25`](https://github.com/NixOS/nixpkgs/commit/6ba6ce745f48530f7c8463dd92aa660257767e25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ba6ce745f48530f7c8463dd92aa660257767e25..pull/608515/head))
Merge: [`6e4e01f99dc1816754bc3f1e9cb6daa218de1443`](https://github.com/NixOS/nixpkgs/commit/6e4e01f99dc1816754bc3f1e9cb6daa218de1443)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52329506476/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hjnlfgnz3v1k5f6aglygrs8vihyhrpss-radicle-httpd-0.32.0 \
  /nix/store/finzhjgwxxfk4mi4akch301mifj7fs24-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9bi96yvi7md5adjzw39xp32binb8b3c9-radicle-httpd-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rlbykcjk6h312bv5mkbwiwv5c8a8fhr1-radicle-httpd-0.32.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 1 package built:

- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
