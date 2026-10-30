From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: 1.14.2 -> 1.15.5
Date: Fri, 30 Oct 2026 19:02:53 +0000
Message-ID: <563539.c6531215422@nixpkgs.nixlore.dev>
In-Reply-To: <563539@nixpkgs.nixlore.dev>
References: <563539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563539#issuecomment-6531215422
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030190253.S62WutG25FKqoU3fwUsghenhDecF2cy_x_j923lJtt4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563539`
Commit: [`5c672a94d486d84f8071a39fc550dec00ecf6a80`](https://github.com/NixOS/nixpkgs/commit/5c672a94d486d84f8071a39fc550dec00ecf6a80) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c672a94d486d84f8071a39fc550dec00ecf6a80..pull/563539/head))
Merge: [`bcb42e6a138e03b5913e1c461c493a5b65f8295b`](https://github.com/NixOS/nixpkgs/commit/bcb42e6a138e03b5913e1c461c493a5b65f8295b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41109730100/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9mx005f7jk7ay87r4phjhsm67kdil7lc-avalanchego-1.15.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8hj8d0pvc925mvyg7divvka97cfl4wzd-avalanchego-1.15.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibg6gx9f1al5q5hrjdndh3v4zglg9fgj-avalanchego-1.15.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avalanchego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avalanchego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- avalanchego
