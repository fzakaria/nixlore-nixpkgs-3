From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-markdownlint: 0-unstable-2026-06-17 -> 0-unstable-2027-01-01
Date: Fri, 06 Nov 2026 09:16:18 +0000
Message-ID: <539394.c6681447092@nixpkgs.nixlore.dev>
In-Reply-To: <539394@nixpkgs.nixlore.dev>
References: <539394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539394#issuecomment-6681447092
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106091618.aXVS4FPt2usvrJc0GmxVMOgAR5AAWbBCl7wal0oH9Kg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 539394`
Commit: [`15704142228a58b76e1f3cc11d93b6564425affe`](https://github.com/NixOS/nixpkgs/commit/15704142228a58b76e1f3cc11d93b6564425affe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15704142228a58b76e1f3cc11d93b6564425affe..pull/539394/head))
Merge: [`1d4aa967fc131170a6cb092bfa928402f4f8146f`](https://github.com/NixOS/nixpkgs/commit/1d4aa967fc131170a6cb092bfa928402f4f8146f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42181139087/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srhhnhr7n3ajb8441k7z77cwqmjgxfir-vimplugin-coc-markdownlint-0-unstable-2026-11-02 \
  /nix/store/qbjvxz3zs823dphihvxy56v2bilqfazz-coc-markdownlint-0-unstable-2026-11-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c95pan5z2gl74i0gxnw9fv2zzcyv0ya2-coc-markdownlint-0-unstable-2026-11-02 \
  /nix/store/kgj41lz3z7a1rn9rdfic5gacicl938lr-vimplugin-coc-markdownlint-0-unstable-2026-11-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v1c1c0aikj7g8f1s0xn6mi1zlxacamch-vimplugin-coc-markdownlint-0-unstable-2026-11-02 \
  /nix/store/xn4xbj2yp4p5awfjqbb5zw9kp3dbyz99-coc-markdownlint-0-unstable-2026-11-02
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-markdownlint
- vimPlugins.coc-markdownlint

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-markdownlint
- vimPlugins.coc-markdownlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-markdownlint
- vimPlugins.coc-markdownlint
