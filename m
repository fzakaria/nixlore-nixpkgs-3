From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kargo: 1.11.4 -> 1.12.10
Date: Sun, 15 Nov 2026 00:03:53 +0000
Message-ID: <588070.c6886304750@nixpkgs.nixlore.dev>
In-Reply-To: <588070@nixpkgs.nixlore.dev>
References: <588070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588070#issuecomment-6886304750
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115000353.e2OYEcjoSIzTFBnaIm25WqLThpwOqBnaMPKx-ZxKF24@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588070`
Commit: [`eb635d51e58635eeeff5f07033956eff7107f10f`](https://github.com/NixOS/nixpkgs/commit/eb635d51e58635eeeff5f07033956eff7107f10f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb635d51e58635eeeff5f07033956eff7107f10f..pull/588070/head))
Merge: [`dcf4d6439341885604043dd6364a12e024f37adb`](https://github.com/NixOS/nixpkgs/commit/dcf4d6439341885604043dd6364a12e024f37adb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655664123/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5dlzzjlvchgy83rb7240zc4d8c253lvv-kargo-1.12.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/933vxnsr5fkinplmzxmg3b5hf0jhxz7d-kargo-1.12.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kargo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kargo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kargo
