From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatr: init at 0-unstable-2026-12-20
Date: Sun, 18 Oct 2026 17:53:52 +0000
Message-ID: <574480.c6253177718@nixpkgs.nixlore.dev>
In-Reply-To: <574480@nixpkgs.nixlore.dev>
References: <574480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574480#issuecomment-6253177718
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018175352.h193cY2Uiuz8d_-_CdutITR1mGWQ0SN-hxVXrdp0oeY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 574480 -p tatr -p tatr.tests`
Commit: [`9addb927efe7c1a0ecbdc80b78c2d37d8ff2fbec`](https://github.com/NixOS/nixpkgs/commit/9addb927efe7c1a0ecbdc80b78c2d37d8ff2fbec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9addb927efe7c1a0ecbdc80b78c2d37d8ff2fbec..pull/574480/head))
Merge: [`8b3c83c77a9a73fefaa952791b0d22f267d45d3d`](https://github.com/NixOS/nixpkgs/commit/8b3c83c77a9a73fefaa952791b0d22f267d45d3d)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/39151408829/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/bnpxxf0g4ng2szqcnqr71hi61wjgdsfm-tatr-simple-test \
  /nix/store/yfs9m6djl4lfhrmjpzv217c8k35g3abq-tatr-0-unstable-2026-10-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/vsyy5d2341hpmlp38m5pyiacyklfhq6v-tatr-simple-test \
  /nix/store/x697p336dwbvz2syqn69797fiz0l0ipd-tatr-0-unstable-2026-10-18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/2gps8skvbr6n8kbh0p01fpszh9y87xhl-tatr-simple-test \
  /nix/store/hff78122kxvnh30rdvz5rsyya976f329-tatr-0-unstable-2026-10-18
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
