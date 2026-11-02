From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatr: init at 0-unstable-2026-12-20
Date: Mon, 02 Nov 2026 08:11:21 +0000
Message-ID: <574480.c6572263885@nixpkgs.nixlore.dev>
In-Reply-To: <574480@nixpkgs.nixlore.dev>
References: <574480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574480#issuecomment-6572263885
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102081121.8l9Ro1dajc3Oh_FTpS3MTX0qeKfZgCwJwg7vhmfjqHM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 574480 -p tatr -p tatr.tests`
Commit: [`4f55181f5eb6c301962d35d63ed08824e63df484`](https://github.com/NixOS/nixpkgs/commit/4f55181f5eb6c301962d35d63ed08824e63df484) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f55181f5eb6c301962d35d63ed08824e63df484..pull/574480/head))
Merge: [`d55f19d6376fcb2d183f65e5841dd9fa1c1a62bb`](https://github.com/NixOS/nixpkgs/commit/d55f19d6376fcb2d183f65e5841dd9fa1c1a62bb)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/41410671373/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/f0p5lk4kcfk84jx4285rplljqh7fwa2h-tatr-0-unstable-2026-10-23 \
  /nix/store/wzzgj6f06ilkhs8paa08gnkpfqxrbr7n-tatr-simple-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/wlpx050b68v76vdb77f75cr7p9fxrqhn-tatr-simple-test \
  /nix/store/n0hpv1y437bskjcxc1vy80s7br5fr66l-tatr-0-unstable-2026-10-23
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/63ygxhxhnpzhpcbs0zhak3z5y05zpl0s-tatr-simple-test \
  /nix/store/2pyh7glwv5p8izyqgbd8ifbjkhz7pv1c-tatr-0-unstable-2026-10-23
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
