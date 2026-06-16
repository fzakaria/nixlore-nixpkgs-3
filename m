From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomacro: 2.7-unstable-2024-01-07 -> 2.7-unstable-2026-12-13
Date: Tue, 16 Jun 2026 07:58:29 +0000
Message-ID: <532222.c4716248002@nixpkgs.nixlore.dev>
In-Reply-To: <532222@nixpkgs.nixlore.dev>
References: <532222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532222#issuecomment-4716248002
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616075829.Mz5DivmiBvXd3rRe-xf9RGd_j_oq-TsGP0vU7qOQ3Kw@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532222`
Commit: [`01d12cd814f7d4031fe11dd599d50f21a01b2350`](https://github.com/NixOS/nixpkgs/commit/01d12cd814f7d4031fe11dd599d50f21a01b2350) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01d12cd814f7d4031fe11dd599d50f21a01b2350..pull/532222/head))
Merge: [`ca65fafaf00e2d289a3a99c159847fcf808b8de5`](https://github.com/NixOS/nixpkgs/commit/ca65fafaf00e2d289a3a99c159847fcf808b8de5)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27602539749

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532222-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3wcrrjhmvf5q683fd2kny2032q7ayqi9-gomacro-2.7-unstable-2024-01-07
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-532222-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w71dkmhjvsdbz3x4fxfmdsxxc81cs09y-gomacro-2.7-unstable-2024-01-07
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532222-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x27vzqyc02szcq18c1rxa4xvj3vy6bwh-gomacro-2.7-unstable-2024-01-07
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-532222-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8sg26x3q11j034hcp7x4lr28kg3fq0ci-gomacro-2.7-unstable-2024-01-07
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gomacro

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gomacro

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gomacro

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gomacro
