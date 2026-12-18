From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Fri, 18 Dec 2026 18:22:31 +0000
Message-ID: <604323.c7849531826@nixpkgs.nixlore.dev>
In-Reply-To: <604323@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#issuecomment-7849531826
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604323`
Commit: [`51f5243c082361ae0d43bd9b38ab0736beb097c8`](https://github.com/NixOS/nixpkgs/commit/51f5243c082361ae0d43bd9b38ab0736beb097c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51f5243c082361ae0d43bd9b38ab0736beb097c8..pull/604323/head))
Merge: [`8dbc28b156039264894d348bc7f588bdb7d2516a`](https://github.com/NixOS/nixpkgs/commit/8dbc28b156039264894d348bc7f588bdb7d2516a)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/50356741925/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/8fsj2ysg2x66r49a4qma4gyhf58ip8kk-bold-0.2.0-unstable-2025-07-22
```
---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bold
