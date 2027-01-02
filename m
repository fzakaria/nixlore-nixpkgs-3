From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo-unwrapped: 2.11.14 -> 2.11.18
Date: Sat, 02 Jan 2027 08:52:10 +0000
Message-ID: <607394.c8303129318@nixpkgs.nixlore.dev>
In-Reply-To: <607394@nixpkgs.nixlore.dev>
References: <607394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607394#issuecomment-8303129318
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 607394`
Commit: [`51be3a8f6ebce1a11389fcaac4a0b6a9d0a82157`](https://github.com/NixOS/nixpkgs/commit/51be3a8f6ebce1a11389fcaac4a0b6a9d0a82157) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/51be3a8f6ebce1a11389fcaac4a0b6a9d0a82157..pull/607394/head))
Merge: [`96e16c831fa74b2a6478d8332afb020df637aa7b`](https://github.com/NixOS/nixpkgs/commit/96e16c831fa74b2a6478d8332afb020df637aa7b)

Triggered by @zehuajun (87254340)
Logs: https://github.com/zehuajun/nixpkgs-review-gha/actions/runs/53268677675/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://zehuajun-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    zehuajun-nixpkgs-review.cachix.org-1:q+oxVjBGAO1WWAwqo2hZJjVy7v1yf6xMlELXy8WJzFI=
  ' \
  /nix/store/3s22xs8y162g0j7vwrmagjagygx12ldl-turbo-unwrapped-2.11.18 \
  /nix/store/brrjfivg890yqmdahjlnxxcll6n1gwim-modrinth-app-unwrapped-0.25.0 \
  /nix/store/1c1nkr86ngrjpcclymzpqjn5ms5cad9r-turbo-2.11.18 \
  /nix/store/jisxnaghxnzs0948brk0hwyl6ws7db62-perses-0.55.1 \
  /nix/store/gmm3syd42w2psylk21xbhg53fw4pxzda-modrinth-app-0.25.0 \
  /nix/store/g9pwq36bk6s0f8cfjx0rphjixy242443-perses-0.55.1-cue
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://zehuajun-nixpkgs-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    zehuajun-nixpkgs-review.cachix.org-1:q+oxVjBGAO1WWAwqo2hZJjVy7v1yf6xMlELXy8WJzFI=
  ' \
  /nix/store/d2z4x7hh3nwhfzgg0bp1jz2k4j7c0zf5-modrinth-app-unwrapped-0.25.0 \
  /nix/store/sl2fbk4gkdfnga8gks5s744fdd5k2v3l-perses-0.55.1 \
  /nix/store/wndx1dyws2gh9rnyxpiz1zkf681n90wq-perses-0.55.1-cue \
  /nix/store/wsjrk90k6crj93h2dwa9l70q04izl60s-turbo-unwrapped-2.11.18 \
  /nix/store/iynphsvwr73y8adf62jax010fwyxvimg-modrinth-app-0.25.0 \
  /nix/store/6iv8529d705ls9r5bj6qymz2mbr3gkgc-turbo-2.11.18
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- gitbutler
:white_check_mark: 5 packages built:

- modrinth-app-unwrapped
- modrinth-app
- turbo
- turbo-unwrapped
- perses

---
### `aarch64-linux`
:x: 1 package failed to build:

- gitbutler
:white_check_mark: 5 packages built:

- modrinth-app-unwrapped
- modrinth-app
- turbo
- turbo-unwrapped
- perses
