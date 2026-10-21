From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subnetcalc: 2.7.5 -> 3.0.2
Date: Wed, 21 Oct 2026 11:42:46 +0000
Message-ID: <569639.c6315057501@nixpkgs.nixlore.dev>
In-Reply-To: <569639@nixpkgs.nixlore.dev>
References: <569639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569639#issuecomment-6315057501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021114246.b_-o61Sod4NHmY29PXFFlt1mbokU2c5njg9U104UQPU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 569639`
Commit: [`9c6af287627e9b19026d52351598f40c1b730b8b`](https://github.com/NixOS/nixpkgs/commit/9c6af287627e9b19026d52351598f40c1b730b8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c6af287627e9b19026d52351598f40c1b730b8b..pull/569639/head))
Merge: [`63b8b76b1555e7f22b0aec1c9e4db25dca36664a`](https://github.com/NixOS/nixpkgs/commit/63b8b76b1555e7f22b0aec1c9e4db25dca36664a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39593481586/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rda0kdq7xbw0w11f2cl1pcrmqhs8091i-subnetcalc-2.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0mdcgimgvgyqaapz99ikbw9m9igln724-subnetcalc-2.7.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hqz3i4sm9wiwz4jilmq7aim5j1pnszcy-subnetcalc-2.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- subnetcalc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- subnetcalc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- subnetcalc
