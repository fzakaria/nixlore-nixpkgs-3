From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steampipePackages.steampipe-plugin-aws: 1.35.0 -> 1.38.2
Date: Fri, 27 Nov 2026 04:52:09 +0000
Message-ID: <593790.c7210159821@nixpkgs.nixlore.dev>
In-Reply-To: <593790@nixpkgs.nixlore.dev>
References: <593790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593790#issuecomment-7210159821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127045209.OsoNoSYPj6M5-ucYDcrXSqJ2Tfb5xYT-R-IKndKCe3M@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593790`
Commit: [`09295b27b4f7a5c027252939840717cea7bd3444`](https://github.com/NixOS/nixpkgs/commit/09295b27b4f7a5c027252939840717cea7bd3444) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09295b27b4f7a5c027252939840717cea7bd3444..pull/593790/head))
Merge: [`d7dc06f6b854f98c0f6ead208e08fe62ccbcb4c9`](https://github.com/NixOS/nixpkgs/commit/d7dc06f6b854f98c0f6ead208e08fe62ccbcb4c9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45939636278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cxqs8cv79iysffafcb62hsyiy26ypsgx-steampipe-plugin-aws-1.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vj35wv3b1xdjx5r82xwl8bqdl87dk5qx-steampipe-plugin-aws-1.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- steampipePackages.steampipe-plugin-aws

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- steampipePackages.steampipe-plugin-aws
