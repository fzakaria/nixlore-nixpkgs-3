From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freescout: 1.8.252 -> 1.8.256
Date: Sun, 22 Nov 2026 08:49:26 +0000
Message-ID: <591590.c7076758608@nixpkgs.nixlore.dev>
In-Reply-To: <591590@nixpkgs.nixlore.dev>
References: <591590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591590#issuecomment-7076758608
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122084926.OBSM0_IIIyIPqT0akULbpOLuXwAtpMWYC-bvFEyPwaU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591590`
Commit: [`931bbd5aa622fe66d1c68682b3d6e287cf5294f3`](https://github.com/NixOS/nixpkgs/commit/931bbd5aa622fe66d1c68682b3d6e287cf5294f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/931bbd5aa622fe66d1c68682b3d6e287cf5294f3..pull/591590/head))
Merge: [`c2f7f0005b91cac277c5fee5b5fc856888eab153`](https://github.com/NixOS/nixpkgs/commit/c2f7f0005b91cac277c5fee5b5fc856888eab153)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45003394330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wgr3h5dxxv45rsj2y245xmppwn7yg7h6-freescout-1.8.252
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0sx4v3w5s4drz25jhgvrwi7mgz87msn6-freescout-1.8.252
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m9k3gidxfg6h86fd5fyga207i5yx8fvm-freescout-1.8.252
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- freescout

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- freescout

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- freescout
