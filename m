From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-azure: 1.13.0 -> 1.19.3
Date: Thu, 22 Oct 2026 02:37:06 +0000
Message-ID: <566493.c6331325518@nixpkgs.nixlore.dev>
In-Reply-To: <566493@nixpkgs.nixlore.dev>
References: <566493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566493#issuecomment-6331325518
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022023706.2CmBZ2Ez7yZhnZ_wJTkkDvUxWWyRuBo55kUojk0WGdo@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 566493`
Commit: [`f1273a4445ac0217e41be872ac06e493772e804a`](https://github.com/NixOS/nixpkgs/commit/f1273a4445ac0217e41be872ac06e493772e804a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f1273a4445ac0217e41be872ac06e493772e804a..pull/566493/head))
Merge: [`23f6379d3f14c4b8c51da337cb108056fd74946d`](https://github.com/NixOS/nixpkgs/commit/23f6379d3f14c4b8c51da337cb108056fd74946d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39710847975/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yxcwa7z7v5kzdcnhfb179nrrv3f87dx3-steampipe-plugin-azure-1.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns9zrn06v4m88js11sjjp564kxlndcnh-steampipe-plugin-azure-1.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pqbv70k90wdpr15wq7pava2rbb0c74d-steampipe-plugin-azure-1.16.0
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
