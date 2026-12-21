From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 5.6.2 -> 5.8.0
Date: Mon, 21 Dec 2026 14:26:49 +0000
Message-ID: <605550.c7915384154@nixpkgs.nixlore.dev>
In-Reply-To: <605550@nixpkgs.nixlore.dev>
References: <605550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605550#issuecomment-7915384154
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221142649.zifp6uyntxvlxHU1CDhv9kqqbZUYBDdtuNd1bXjWyNQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 605550`
Commit: [`581eb9eb659d36dd029529ef99ecdcf06e58cc4f`](https://github.com/NixOS/nixpkgs/commit/581eb9eb659d36dd029529ef99ecdcf06e58cc4f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/581eb9eb659d36dd029529ef99ecdcf06e58cc4f..pull/605550/head))
Merge: [`4ca64be84c14273c7db2e7d5e63e0a5ad4446695`](https://github.com/NixOS/nixpkgs/commit/4ca64be84c14273c7db2e7d5e63e0a5ad4446695)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/50819780696/attempts/1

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
---
### `x86_64-linux`
:x: 1 package failed to build:

- photoview
:white_check_mark: 2 packages built:

- darktable
- photoprism

---
### `aarch64-linux`
:x: 1 package failed to build:

- photoview
:white_check_mark: 2 packages built:

- darktable
- photoprism

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- darktable
