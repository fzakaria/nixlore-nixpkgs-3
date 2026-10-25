From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-acl: 0.0.1-unstable-2026-05-29 -> 0.0.1-unstable-2026-12-16
Date: Sun, 25 Oct 2026 13:25:41 +0000
Message-ID: <529827.c6398215338@nixpkgs.nixlore.dev>
In-Reply-To: <529827@nixpkgs.nixlore.dev>
References: <529827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529827#issuecomment-6398215338
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025132541.jweTRL22ARJqS0Nr5j9OdZhugtQEsRIyd3wpQqfZqwU@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 529827`
Commit: [`b32466ba34e830f8a2f988ac3edad51c5a5108ee`](https://github.com/NixOS/nixpkgs/commit/b32466ba34e830f8a2f988ac3edad51c5a5108ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b32466ba34e830f8a2f988ac3edad51c5a5108ee..pull/529827/head))
Merge: [`6cf712e894ad312f08441193d77515cfb0fab5e5`](https://github.com/NixOS/nixpkgs/commit/6cf712e894ad312f08441193d77515cfb0fab5e5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40197081621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/byf4lf42sxxx50i8f346v5md1qpnbmpz-uutils-acl-0.0.1-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/czdqmgbbx430pz4hgysxw90ly84rif52-uutils-acl-0.0.1-unstable-2026-10-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1jwvgnag1hk2gpjs0fkg12wc30lxcrd-uutils-acl-0.0.1-unstable-2026-10-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-acl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-acl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uutils-acl
