From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatr: init at 0-unstable-2026-12-20
Date: Sat, 28 Nov 2026 20:37:43 +0000
Message-ID: <574480.c7245424756@nixpkgs.nixlore.dev>
In-Reply-To: <574480@nixpkgs.nixlore.dev>
References: <574480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574480#issuecomment-7245424756
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128203743.93yvCQeJhtU1OmixF9zil1jFxcjdiw7GWV9t-srhG1g@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 574480 --tests`
Commit: [`6a9fd01e6ed8a9179be4a6769de3a1656ebb7deb`](https://github.com/NixOS/nixpkgs/commit/6a9fd01e6ed8a9179be4a6769de3a1656ebb7deb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a9fd01e6ed8a9179be4a6769de3a1656ebb7deb..pull/574480/head))
Merge: [`d2544b59406c6af3d79736405e59a6332dde00fb`](https://github.com/NixOS/nixpkgs/commit/d2544b59406c6af3d79736405e59a6332dde00fb)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/46186836159/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/ll42mrf1k2h5idn71q3984mz4k84c455-tatr-0-unstable-2026-11-24 \
  /nix/store/nx22sz15p3jrwhkazc2i7jhkhgag5g0h-tatr-simple-test
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/a9sba9qaa9ywzsc0lqiragzavhsw2yhi-tatr-simple-test \
  /nix/store/8y1q18lxllmza6i3c5j6wbxjlafi6xc3-tatr-0-unstable-2026-11-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/xz65b1qbd724jq0x6rpzgwwmrl9igdkn-tatr-simple-test \
  /nix/store/carrjrlgp9k3y3igkqrwhxb0fzmm1bf5-tatr-0-unstable-2026-11-24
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
