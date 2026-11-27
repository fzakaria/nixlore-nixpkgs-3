From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-storage-azcopy: 10.34.0 -> 10.34.4
Date: Fri, 27 Nov 2026 05:33:57 +0000
Message-ID: <593479.c7210744303@nixpkgs.nixlore.dev>
In-Reply-To: <593479@nixpkgs.nixlore.dev>
References: <593479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593479#issuecomment-7210744303
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127053357.6zPf62WyACLQKPuaDH4FesjizF6i0V8SgHlBEUkblQM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593479`
Commit: [`1b91e40342ef4c12a9daffdc1c436450570a135d`](https://github.com/NixOS/nixpkgs/commit/1b91e40342ef4c12a9daffdc1c436450570a135d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b91e40342ef4c12a9daffdc1c436450570a135d..pull/593479/head))
Merge: [`a937840eae61c053ca4dbd4833099a6bdc5d0b3b`](https://github.com/NixOS/nixpkgs/commit/a937840eae61c053ca4dbd4833099a6bdc5d0b3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946161691/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7scd6l8dxa1zlb08yl8cmlaxc1m0wm4-azure-storage-azcopy-10.34.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pc99nnds3vqpfp3544pqlmsbylzdbv1s-azure-storage-azcopy-10.34.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fkhsradalp2jrxvsddp432nhc3qsvpk-azure-storage-azcopy-10.34.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azure-storage-azcopy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azure-storage-azcopy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- azure-storage-azcopy
