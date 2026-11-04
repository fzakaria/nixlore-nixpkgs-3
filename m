From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-acl: 0.0.1-unstable-2026-05-29 -> 0.0.1-unstable-2026-12-16
Date: Wed, 04 Nov 2026 08:55:47 +0000
Message-ID: <529827.c6626777004@nixpkgs.nixlore.dev>
In-Reply-To: <529827@nixpkgs.nixlore.dev>
References: <529827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529827#issuecomment-6626777004
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104085547.iQoOp9COaa9UeKgEdN64PpSHx0SSOc1Wrt-qLu_aC4M@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 529827`
Commit: [`5688e87469d6c21281576500f85e411cc08158a9`](https://github.com/NixOS/nixpkgs/commit/5688e87469d6c21281576500f85e411cc08158a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5688e87469d6c21281576500f85e411cc08158a9..pull/529827/head))
Merge: [`95c7914c2d17728e17e551369f1ebdc523f6c08f`](https://github.com/NixOS/nixpkgs/commit/95c7914c2d17728e17e551369f1ebdc523f6c08f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41802451743/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5cw8085rb876hqsdyni8qr3mmnl3r1a-uutils-acl-0.0.1-unstable-2026-11-02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5rbjfs7flx2fy6s74ikizkkadsy0gq7n-uutils-acl-0.0.1-unstable-2026-11-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk964c0sqx6dzlw9zczabwn68mxlzj85-uutils-acl-0.0.1-unstable-2026-11-02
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
