From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-azure: 1.13.0 -> 1.19.3
Date: Fri, 30 Oct 2026 18:41:45 +0000
Message-ID: <566493.c6530771489@nixpkgs.nixlore.dev>
In-Reply-To: <566493@nixpkgs.nixlore.dev>
References: <566493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566493#issuecomment-6530771489
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030184145.GUz_Mh9jHwtWDk4cpCjEgdviE8KW0hhYMVAhVQ0g9Dw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 566493`
Commit: [`bef1cdd37f4af0bbeef2e4d205f9d66c2bd60f3b`](https://github.com/NixOS/nixpkgs/commit/bef1cdd37f4af0bbeef2e4d205f9d66c2bd60f3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bef1cdd37f4af0bbeef2e4d205f9d66c2bd60f3b..pull/566493/head))
Merge: [`f1f378df3ab8c0ea60c290d9800f32eef69ee955`](https://github.com/NixOS/nixpkgs/commit/f1f378df3ab8c0ea60c290d9800f32eef69ee955)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41105985204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xj02yi75kgz0c1d164hhpwbcwkq9q5q0-steampipe-plugin-azure-1.16.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mrvpzxchm2d8v4p8cz10cciffqv3zplx-steampipe-plugin-azure-1.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36f2vpy2pd9n29njf31l5kxn6nfwikfr-steampipe-plugin-azure-1.16.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-azure

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-azure

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-azure
