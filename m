From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devbox: 0.22.0 -> 0.23.1
Date: Mon, 30 Nov 2026 05:17:33 +0000
Message-ID: <595319.c7269529799@nixpkgs.nixlore.dev>
In-Reply-To: <595319@nixpkgs.nixlore.dev>
References: <595319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595319#issuecomment-7269529799
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130051733.A_pXUKFchPgD93MrAjojMZf8EBu1w2zJblAa0-QvOP0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595319`
Commit: [`2142337c4b83c059600634413b45f54e8bd799fc`](https://github.com/NixOS/nixpkgs/commit/2142337c4b83c059600634413b45f54e8bd799fc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2142337c4b83c059600634413b45f54e8bd799fc..pull/595319/head))
Merge: [`5578020d67772dc729c2a3395e753e7081f8380c`](https://github.com/NixOS/nixpkgs/commit/5578020d67772dc729c2a3395e753e7081f8380c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46354484972/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7a2kafsmmg22xblym0vsk8ihj5wagkb7-devbox-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hvbdxh99g1n9ccimvwcbxcn7cmm3b5y7-devbox-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m2lpaxmg3d12zdaqvph2swmslmjjmfy9-devbox-0.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- devbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- devbox

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- devbox
