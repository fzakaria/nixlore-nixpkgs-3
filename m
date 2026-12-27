From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: 0.8.0 -> 0.9.0
Date: Sun, 27 Dec 2026 15:29:38 +0000
Message-ID: <608062.c8123835440@nixpkgs.nixlore.dev>
In-Reply-To: <608062@nixpkgs.nixlore.dev>
References: <608062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608062#issuecomment-8123835440
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608062`
Commit: [`5ce52c3382f6108923eeee2b1126fc3e7b2ce0bc`](https://github.com/NixOS/nixpkgs/commit/5ce52c3382f6108923eeee2b1126fc3e7b2ce0bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ce52c3382f6108923eeee2b1126fc3e7b2ce0bc..pull/608062/head))
Merge: [`a716fe9c57c1de48e3c35f57704ec0d5d88e341d`](https://github.com/NixOS/nixpkgs/commit/a716fe9c57c1de48e3c35f57704ec0d5d88e341d)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/52127716952/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/5mmzqwb3is16pyvb4xph9gkgq2vzv275-dnglab-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/8cdpqkrflwz9b6nxxfa42nswzx692sks-dnglab-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/pb7l2lsycbvv4j9nkianhl01fx6mlv7r-dnglab-0.9.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dnglab
