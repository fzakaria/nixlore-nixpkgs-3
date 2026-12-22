From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.2 -> 5.8.0
Date: Tue, 22 Dec 2026 18:48:46 +0000
Message-ID: <605550.c7963409150@nixpkgs.nixlore.dev>
In-Reply-To: <605550@nixpkgs.nixlore.dev>
References: <605550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605550#issuecomment-7963409150
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 605550 -P photoview`
Commit: [`459b3a0600deaab572f63274eca565f9e593384e`](https://github.com/NixOS/nixpkgs/commit/459b3a0600deaab572f63274eca565f9e593384e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/459b3a0600deaab572f63274eca565f9e593384e..pull/605550/head))
Merge: [`bcf8e8c1e27e415606cf71f8fa0e23cf7488cf5b`](https://github.com/NixOS/nixpkgs/commit/bcf8e8c1e27e415606cf71f8fa0e23cf7488cf5b)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/51124911649/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/9yb1fa9f28njrk809abbkz06f0q6fg5s-photoprism-261029-963b58c50 \
  /nix/store/9gl94cxx272jp9s2zd9i2ww2nj3zflh7-darktable-5.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/3ygfbdkmzcy55w3f4zyy9bdd199wgppc-photoprism-261029-963b58c50 \
  /nix/store/c3ilf4k49rrfd50hh87vmlaxx0gjvl75-darktable-5.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/l7lxcnc8qfsrxxynzjkb6kw30ay04xiw-darktable-5.8.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- darktable
- photoprism

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- darktable
- photoprism

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- darktable
