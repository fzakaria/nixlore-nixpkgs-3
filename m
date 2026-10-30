From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-camo: 2.7.7 -> 3.4
Date: Fri, 30 Oct 2026 13:31:54 +0000
Message-ID: <578524.c6524045286@nixpkgs.nixlore.dev>
In-Reply-To: <578524@nixpkgs.nixlore.dev>
References: <578524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578524#issuecomment-6524045286
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030133154.V-ZhXsED0RBu0qGoA43gSL8xkcms6AgLTfUiS2z6PjY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578524`
Commit: [`1e7ac8b609aed7e0ca3a368aec026d2155590466`](https://github.com/NixOS/nixpkgs/commit/1e7ac8b609aed7e0ca3a368aec026d2155590466) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e7ac8b609aed7e0ca3a368aec026d2155590466..pull/578524/head))
Merge: [`c697264af90325681e50cfe97956590b611b7af2`](https://github.com/NixOS/nixpkgs/commit/c697264af90325681e50cfe97956590b611b7af2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41063206674/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r9dpc3592pvl3bcwn4g6kz1qn0457wca-go-camo-3.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2y8qjfb42w177y3fwf0rz9mam6kgahlp-go-camo-3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxp82xl25lx8nxkxmnmwdbnw866nia87-go-camo-3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- go-camo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- go-camo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- go-camo
