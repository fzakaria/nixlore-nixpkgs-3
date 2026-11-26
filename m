From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pluto: 5.24.5 -> 5.24.7
Date: Thu, 26 Nov 2026 01:51:17 +0000
Message-ID: <593246.c7180207038@nixpkgs.nixlore.dev>
In-Reply-To: <593246@nixpkgs.nixlore.dev>
References: <593246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593246#issuecomment-7180207038
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126015117.HfUDfi6iJIBYPCoTAsvGArgZbvBgB2oeyMtLS99Lkis@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593246`
Commit: [`98c39de2823a829b2231a59aa271df2c2aa25287`](https://github.com/NixOS/nixpkgs/commit/98c39de2823a829b2231a59aa271df2c2aa25287) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98c39de2823a829b2231a59aa271df2c2aa25287..pull/593246/head))
Merge: [`60acf04e42dd80eec9b93be3cdfd3f38df46e25e`](https://github.com/NixOS/nixpkgs/commit/60acf04e42dd80eec9b93be3cdfd3f38df46e25e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738046338/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1xrsv157c766p4vc3q63c3mvlrh9x3mr-pluto-5.24.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gpahkqlaz1jk6gs0gvc3pj4bi08wlip-pluto-5.24.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4hwplawh0h5502cx6fpsv3inmvkbwga-pluto-5.24.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pluto

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pluto

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- pluto
