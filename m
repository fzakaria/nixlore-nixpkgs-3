From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schismtracker: 20260524 -> 20261217
Date: Fri, 06 Nov 2026 04:08:31 +0000
Message-ID: <582678.c6676616507@nixpkgs.nixlore.dev>
In-Reply-To: <582678@nixpkgs.nixlore.dev>
References: <582678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582678#issuecomment-6676616507
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106040831.8bW2QDQLU2nh5cmET9oyA1LVG1fp7qZkz_jWHYd0JFg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582678`
Commit: [`28eb9768bafd8597e24288294d0ebba621fe56d1`](https://github.com/NixOS/nixpkgs/commit/28eb9768bafd8597e24288294d0ebba621fe56d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28eb9768bafd8597e24288294d0ebba621fe56d1..pull/582678/head))
Merge: [`399244e66445aa3861874bce28e339f244b48366`](https://github.com/NixOS/nixpkgs/commit/399244e66445aa3861874bce28e339f244b48366)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42160068238/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3b0xgykj3wa02rjfzh67g2vynfcb6lif-schismtracker-20261102
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3d6ksv6znr0bjhkzmiamzn2ny4hcgsqb-schismtracker-20261102
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yyixcppw34z278xih3vr31slw6wi69pp-schismtracker-20261102
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- schismtracker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- schismtracker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- schismtracker
