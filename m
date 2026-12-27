From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnglab: 0.8.0 -> 0.9.0
Date: Sun, 27 Dec 2026 14:24:22 +0000
Message-ID: <608062.c8122544453@nixpkgs.nixlore.dev>
In-Reply-To: <608062@nixpkgs.nixlore.dev>
References: <608062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608062#issuecomment-8122544453
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608062`
Commit: [`b8f00f5f812bebefbd80aa5cdd9835511fd81987`](https://github.com/NixOS/nixpkgs/commit/b8f00f5f812bebefbd80aa5cdd9835511fd81987) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8f00f5f812bebefbd80aa5cdd9835511fd81987..pull/608062/head))
Merge: [`e4009c98a1f88816ba79df85828a42d6be498200`](https://github.com/NixOS/nixpkgs/commit/e4009c98a1f88816ba79df85828a42d6be498200)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/52119474925/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/cf2dqld8qaj1a3m1fp868cw8ac094i3s-dnglab-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/xagx2m142s31inc62i0q6vqwx0h5cil4-dnglab-0.9.0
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
:x: 1 package failed to build:

- dnglab
