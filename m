From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbde: 20240502 -> 20261227
Date: Thu, 22 Oct 2026 19:13:47 +0000
Message-ID: <562319.c6349140393@nixpkgs.nixlore.dev>
In-Reply-To: <562319@nixpkgs.nixlore.dev>
References: <562319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562319#issuecomment-6349140393
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022191347.UXIdSU2zwissWrUCL_a-pkis2KinHVilBIirCLYLc-I@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 562319`
Commit: [`5ad3fad9740bdd8cedc233cab550df7365b78a15`](https://github.com/NixOS/nixpkgs/commit/5ad3fad9740bdd8cedc233cab550df7365b78a15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ad3fad9740bdd8cedc233cab550df7365b78a15..pull/562319/head))
Merge: [`4a0385b8aaa722709ddc29a1f32e1b934d3abd37`](https://github.com/NixOS/nixpkgs/commit/4a0385b8aaa722709ddc29a1f32e1b934d3abd37)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39835996328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zg5dn0bypmnvaip9frk2lbr74wjg9qqj-libbde-20260916
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhia1fxlyyxf2742ix683gbz6wm96s78-libbde-20260916
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- libbde

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- libbde

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- libbde
