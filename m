From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigil: 2.8.1 -> 2.8.7
Date: Sat, 07 Nov 2026 09:28:08 +0000
Message-ID: <583832.c6705054619@nixpkgs.nixlore.dev>
In-Reply-To: <583832@nixpkgs.nixlore.dev>
References: <583832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583832#issuecomment-6705054619
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261107092808.x-twsMNvv3shQQRQqLTbpG2wja_Z8C07wHuB2ogkvOA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583832`
Commit: [`165439b375ba87e7c11ab1b9a9ce22e54e38837c`](https://github.com/NixOS/nixpkgs/commit/165439b375ba87e7c11ab1b9a9ce22e54e38837c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/165439b375ba87e7c11ab1b9a9ce22e54e38837c..pull/583832/head))
Merge: [`76535a7c12a3bde7b6c4f3f8f64cde75dfb783c3`](https://github.com/NixOS/nixpkgs/commit/76535a7c12a3bde7b6c4f3f8f64cde75dfb783c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42358735976/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/01l5k1b4l9qnhqszjiv5a4limx3as16y-sigil-2.8.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aqmmwlbs6n5ad8cxpdhah2y3gbybj398-sigil-2.8.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2yqp2a51b4g3mhk1qg3kr0h97cj3ii66-sigil-2.8.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sigil

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sigil

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigil
