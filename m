From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alps: 1.4.2 -> 1.5.5
Date: Mon, 28 Dec 2026 22:30:16 +0000
Message-ID: <607911.c8166404158@nixpkgs.nixlore.dev>
In-Reply-To: <607911@nixpkgs.nixlore.dev>
References: <607911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607911#issuecomment-8166404158
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607911`
Commit: [`ffc60dcbb37d7fe8f3be59e3a664742b88772d18`](https://github.com/NixOS/nixpkgs/commit/ffc60dcbb37d7fe8f3be59e3a664742b88772d18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffc60dcbb37d7fe8f3be59e3a664742b88772d18..pull/607911/head))
Merge: [`96c81576b683d0a649e1b65242e79c954ba605b7`](https://github.com/NixOS/nixpkgs/commit/96c81576b683d0a649e1b65242e79c954ba605b7)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/52398852699/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/m1f8v8kibz71ly8ihq50xh6s8j2cs2xi-alps-1.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/p9xhrdi14a83g7air8x8gnjxi8zqhcm4-alps-1.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alps

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alps
