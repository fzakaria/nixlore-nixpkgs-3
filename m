From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-hostname: 0-unstable-2026-05-12 -> 0-unstable-2026-12-09
Date: Mon, 02 Nov 2026 10:22:21 +0000
Message-ID: <522717.c6574732339@nixpkgs.nixlore.dev>
In-Reply-To: <522717@nixpkgs.nixlore.dev>
References: <522717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522717#issuecomment-6574732339
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102102221.ikh1iGT51MJT_ZCqLJnoP6PoypXNU8yj-kbLb4EoBIU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 522717`
Commit: [`b8f6c3a87387c5083b3b21a7718390740070b3bf`](https://github.com/NixOS/nixpkgs/commit/b8f6c3a87387c5083b3b21a7718390740070b3bf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8f6c3a87387c5083b3b21a7718390740070b3bf..pull/522717/head))
Merge: [`8e20504fad3365f5b1e2a7eeb721cd20efb89539`](https://github.com/NixOS/nixpkgs/commit/8e20504fad3365f5b1e2a7eeb721cd20efb89539)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41426763202/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcky4am5jah55kqadrzya265pxs9gm13-uutils-hostname-0-unstable-2026-10-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/an0q7fkl240nrgwk5r5zwr96h5h6lcvi-uutils-hostname-0-unstable-2026-10-28
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qz6gg04ipav41q8l1cszgz713zdyvk37-uutils-hostname-0-unstable-2026-10-28
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uutils-hostname
