From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hath-rust: 1.19.0 -> 1.19.1
Date: Sat, 02 Jan 2027 06:33:20 +0000
Message-ID: <603860.c8300902682@nixpkgs.nixlore.dev>
In-Reply-To: <603860@nixpkgs.nixlore.dev>
References: <603860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603860#issuecomment-8300902682
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`13a455c`](https://github.com/Defelo/nixpkgs-review-gha/commit/13a455c5d5b9f4dca3a5365f74a49aebaf5c7e49))

Command: `nixpkgs-review pr 603860`
Commit: [`519d6bf856c03f858600d60318c74d6a16f1835e`](https://github.com/NixOS/nixpkgs/commit/519d6bf856c03f858600d60318c74d6a16f1835e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/519d6bf856c03f858600d60318c74d6a16f1835e..pull/603860/head))
Merge: [`7e15871d0f4379e13568c8f1c24999cb27f84c41`](https://github.com/NixOS/nixpkgs/commit/7e15871d0f4379e13568c8f1c24999cb27f84c41)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/53256571386/attempts/3

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/fx58rfg3r33ga1h572f64rdq95q49f3d-hath-rust-1.19.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/pmxp72bpq3r41b7gr7b034jra1i3wmgx-hath-rust-1.19.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1xr7isn9ikvzqv0sd1xwsp19ysn8w726-hath-rust-1.19.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hath-rust

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hath-rust

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hath-rust
