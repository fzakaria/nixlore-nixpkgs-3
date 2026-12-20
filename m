From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatr: init at 0-unstable-2026-12-20
Date: Sun, 20 Dec 2026 18:45:41 +0000
Message-ID: <574480.c7892413620@nixpkgs.nixlore.dev>
In-Reply-To: <574480@nixpkgs.nixlore.dev>
References: <574480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574480#issuecomment-7892413620
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 574480 --tests`
Commit: [`fcf98d6a7ed9ac6d38cbbec93e437a43355d22ca`](https://github.com/NixOS/nixpkgs/commit/fcf98d6a7ed9ac6d38cbbec93e437a43355d22ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fcf98d6a7ed9ac6d38cbbec93e437a43355d22ca..pull/574480/head))
Merge: [`a43c7b73295ac29270bee24bbf920d2a8491a14b`](https://github.com/NixOS/nixpkgs/commit/a43c7b73295ac29270bee24bbf920d2a8491a14b)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/50664392002/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/m5avjbyz5yblkdc2zkdcpz7zpzpljcjw-tatr-simple-test \
  /nix/store/bj2c598rnhd8lslbbd5gz8a4j1b2sm07-tatr-0-unstable-2026-12-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/qxq21qf8jr7rhkvh77jmip0qgrx71njs-tatr-0-unstable-2026-12-20 \
  /nix/store/mk544yvqh3a75k1pf2ac8l5ban8m2ich-tatr-simple-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8fji18axphpq5c1j51yqn4vzlpa9ahmr-tatr-simple-test \
  /nix/store/zhpm97y1j1hq2nqhrbmraw8zhz7q01bh-tatr-0-unstable-2026-12-20
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- tatr.tests.simple-test

  :white_check_mark: 1 package built:

- tatr

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- tatr.tests.simple-test

  :white_check_mark: 1 package built:

- tatr

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 test built:

- tatr.tests.simple-test

  :white_check_mark: 1 package built:

- tatr
