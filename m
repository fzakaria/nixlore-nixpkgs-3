From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-markdownlint: 0-unstable-2026-06-17 -> 0-unstable-2027-01-01
Date: Fri, 23 Oct 2026 20:57:50 +0000
Message-ID: <539394.c6374598601@nixpkgs.nixlore.dev>
In-Reply-To: <539394@nixpkgs.nixlore.dev>
References: <539394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539394#issuecomment-6374598601
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023205750.g_X52MAIuDiVRn-BXAJIlQXp60Am9342nlSPGF9t0bU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539394`
Commit: [`e1be3dc530e5f2a314bf6fbd06359048df831f16`](https://github.com/NixOS/nixpkgs/commit/e1be3dc530e5f2a314bf6fbd06359048df831f16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e1be3dc530e5f2a314bf6fbd06359048df831f16..pull/539394/head))
Merge: [`ae3f09f50f17ebc0a7e20e4bacff255f06b1e838`](https://github.com/NixOS/nixpkgs/commit/ae3f09f50f17ebc0a7e20e4bacff255f06b1e838)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40019111121/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jryzcv471pfgyldnykrmx8q3qnwggwq-coc-markdownlint-0-unstable-2026-10-01 \
  /nix/store/s9xd31sxgkz7hnfi8060dw2d3px1indv-vimplugin-coc-markdownlint-0-unstable-2026-10-01
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gd4q5hg6sd5ax32a7panac5rrj9w5zp4-coc-markdownlint-0-unstable-2026-10-01 \
  /nix/store/h711s09rh6vwyv87gla7iizhdr72lv1p-vimplugin-coc-markdownlint-0-unstable-2026-10-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mqp5r7pn9kr9bwaadgzryjb6jn5h5j6k-vimplugin-coc-markdownlint-0-unstable-2026-10-01 \
  /nix/store/cqz2anv3xxajpc5abz1gx4gyz3j0f32n-coc-markdownlint-0-unstable-2026-10-01
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-markdownlint
- vimPlugins.coc-markdownlint

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vimPlugins.coc-markdownlint
- coc-markdownlint

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-markdownlint
- vimPlugins.coc-markdownlint
