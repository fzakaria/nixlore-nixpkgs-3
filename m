From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] istioctl: 1.31.3 -> 1.32.2
Date: Sat, 21 Nov 2026 23:29:39 +0000
Message-ID: <591141.c7070909803@nixpkgs.nixlore.dev>
In-Reply-To: <591141@nixpkgs.nixlore.dev>
References: <591141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591141#issuecomment-7070909803
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121232939.GsifeHey2qhPuPfIFTU0am_YeCT5wS8Z9FGnuM51l2Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591141`
Commit: [`31b903415a639afd0278ff458938285f4d06cf21`](https://github.com/NixOS/nixpkgs/commit/31b903415a639afd0278ff458938285f4d06cf21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31b903415a639afd0278ff458938285f4d06cf21..pull/591141/head))
Merge: [`f3b332b849069407b22c4209813603d91da5420f`](https://github.com/NixOS/nixpkgs/commit/f3b332b849069407b22c4209813603d91da5420f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44960792046/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/449wv7ak9yflfragbljjdfk8jg6j9p8x-istioctl-1.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01mz22206j233zm6p1b04i7fqc11lcjn-istioctl-1.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0x70wjxnkwi3rldxic2kcvymkg2a7m18-istioctl-1.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- istioctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- istioctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- istioctl
