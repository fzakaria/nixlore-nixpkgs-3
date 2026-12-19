From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua-unstable: 0.20.0-dev.2 -> 0.20.0-dev.3
Date: Sat, 19 Dec 2026 13:31:16 +0000
Message-ID: <604640.c7867955978@nixpkgs.nixlore.dev>
In-Reply-To: <604640@nixpkgs.nixlore.dev>
References: <604640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604640#issuecomment-7867955978
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0bbcfc`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0bbcfc13d1deea065b8a846eb361014d2024c7d))

Command: `nixpkgs-review pr 604640 --tests`
Commit: [`ee7b81950923f5a332f7b6612098e04343aac5cf`](https://github.com/NixOS/nixpkgs/commit/ee7b81950923f5a332f7b6612098e04343aac5cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee7b81950923f5a332f7b6612098e04343aac5cf..pull/604640/head))
Merge: [`3322ccfb4d71d51fcc06b8bfd6edec7aa374fd84`](https://github.com/NixOS/nixpkgs/commit/3322ccfb4d71d51fcc06b8bfd6edec7aa374fd84)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/50490372496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z2fg21rg6slwyjidiwyznjyas6p72mvk-uiua-test-run \
  /nix/store/zm77nj8pf400kgddwr1k485gwsl6pf3i-uiua-0.19.1 \
  /nix/store/b2byf7ixxp84pszd0ndmiq7li87h27kx-uiua-test-run \
  /nix/store/67nigmbf5ax1n9sigf3gkp46x711wwx9-uiua-0.20.0-dev.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mgbgl2msn70xyks11alj0db700sjgm30-uiua-test-run \
  /nix/store/939s5gdww56a0fb9j14wjd28abplxihy-uiua-0.19.1 \
  /nix/store/9x1bzhrl92m2f7fdy086fjpif5bq5xvv-uiua-0.20.0-dev.3 \
  /nix/store/rp7cazk8zr6pvn2f367kw7dri4kk1sqv-uiua-test-run
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vqmc3ifn9wiwgqbj0jn6n2nxzsjdz980-uiua-test-run \
  /nix/store/whg29wbd223dvz7b05nml33d7brwzn10-uiua-0.20.0-dev.3 \
  /nix/store/fg3v70rj3cx77b0kn6c5iix0micp3ah0-uiua-test-run \
  /nix/store/cmf7ap9h5b4mkla74nj0h472blzb8frf-uiua-0.19.1
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- uiua-unstable.tests.run
- uiua.tests.run
:white_check_mark: 2 packages built:

- uiua-unstable
- uiua

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- uiua.tests.run
- uiua-unstable.tests.run
:white_check_mark: 2 packages built:

- uiua
- uiua-unstable

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- uiua-unstable.tests.run
- uiua.tests.run
:white_check_mark: 2 packages built:

- uiua
- uiua-unstable
