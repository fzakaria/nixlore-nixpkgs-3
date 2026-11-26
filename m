From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-rescript: 6.0.0-unstable-2026-11-04 -> 6.0.0-unstable-2026-12-24
Date: Thu, 26 Nov 2026 01:24:31 +0000
Message-ID: <593366.c7179742835@nixpkgs.nixlore.dev>
In-Reply-To: <593366@nixpkgs.nixlore.dev>
References: <593366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593366#issuecomment-7179742835
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126012431.Asmo8MtikQa3wBiU0lXFboGNyImySfl0gHwG-PwRVdg@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593366`
Commit: [`59d8110495f0ae6eca0853bd7e38090e03f154e4`](https://github.com/NixOS/nixpkgs/commit/59d8110495f0ae6eca0853bd7e38090e03f154e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/59d8110495f0ae6eca0853bd7e38090e03f154e4..pull/593366/head))
Merge: [`37fd3a7220c167c3e5600b950b354bc6dfec4f51`](https://github.com/NixOS/nixpkgs/commit/37fd3a7220c167c3e5600b950b354bc6dfec4f51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734043210/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pv25wnfmjm4icpik0pdyhi8awf49n9d-tree-sitter-rescript-6.0.0-unstable-2026-11-15 \
  /nix/store/4w9r28fisk65y6shmg64zgd4gwkdnyvd-python3.14-tree-sitter-rescript-6.0.0+unstable20261115-dist \
  /nix/store/0dra19bdhzjinzjkbwa47r44xa9dckpg-steelix-0-unstable-2026-10-22 \
  /nix/store/v7dfpcp4s831y2wnkw6mz4nw46bbybia-evil-helix-20250915 \
  /nix/store/5bhkji8q4y0g192681inv303fkdracc3-diffsitter-0.8.4 \
  /nix/store/2pjq4cdxfy9grngqa7s94aqm3vxi7f50-helix-25.07.1 \
  /nix/store/lwh770z13fmihbxf2yk1cldk3954wxyl-python3.14-tree-sitter-rescript-6.0.0+unstable20261115 \
  /nix/store/sra09g9c7k4lg2xxsmhs4m4c5rb58bb2-python3.13-tree-sitter-rescript-6.0.0+unstable20261115 \
  /nix/store/jmaz7py00ii11v6lgda76wzlpvm8cdhd-python3.13-tree-sitter-rescript-6.0.0+unstable20261115-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/05fvvx5jq9cpdk4hbl50z7wcq0fdaqvm-python3.13-tree-sitter-rescript-6.0.0+unstable20261115-dist \
  /nix/store/ks38vsk3gvq1gchy4vrdnhp2xy523i1c-helix-25.07.1 \
  /nix/store/wkjdnm4zqnc38babn594aiyxrky0liq8-python3.13-tree-sitter-rescript-6.0.0+unstable20261115 \
  /nix/store/b5hk5p0gibppqfj5fhvf96sl5y3i0xdj-python3.14-tree-sitter-rescript-6.0.0+unstable20261115-dist \
  /nix/store/9grkld483mws0b7pj3biyyb2dhxadxkn-evil-helix-20250915 \
  /nix/store/9m9xix2d2jnak32k7p0piih0lq31z5kq-steelix-0-unstable-2026-10-22 \
  /nix/store/ihagsdkd67v4i4kvdhwvkq82bh5j1r11-diffsitter-0.8.4 \
  /nix/store/d6mnc89h202dp1ydm1x65xc2qfw0jhw3-tree-sitter-rescript-6.0.0-unstable-2026-11-15 \
  /nix/store/9wgv3jmnrxi1m2lvhbwl3w4i6qzbm2xm-python3.14-tree-sitter-rescript-6.0.0+unstable20261115
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xgl8i8vfc7a4c43jwkn6aci22d3mifsx-tree-sitter-rescript-6.0.0-unstable-2026-11-15 \
  /nix/store/91xxkhw37czqa1bm8iwrc1jp7vq5jdlk-helix-25.07.1 \
  /nix/store/c4671ybhcdynp6f85bsawm7v7rq8hwzd-steelix-0-unstable-2026-10-22 \
  /nix/store/fw6vcky33azwdpd94sv5jvrallpc6skn-evil-helix-20250915 \
  /nix/store/j99mc46pkj1zh1aa7n87qfmmrhyp789c-python3.13-tree-sitter-rescript-6.0.0+unstable20261115-dist \
  /nix/store/rljrrfjik2ks1bdh64cw051451avgvcy-diffsitter-0.8.4 \
  /nix/store/frbyr399y5wlgz8wwfibmv2srsggmny3-python3.14-tree-sitter-rescript-6.0.0+unstable20261115 \
  /nix/store/9nmvq8y0iyxg00k231af0w62nxixr5h8-python3.14-tree-sitter-rescript-6.0.0+unstable20261115-dist \
  /nix/store/2w06p645mppykrcsiyfq2zp96lqjks6z-python3.13-tree-sitter-rescript-6.0.0+unstable20261115
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-rescript
- python313Packages.tree-sitter-grammars.tree-sitter-rescript

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-rescript
- python313Packages.tree-sitter-grammars.tree-sitter-rescript

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-rescript
- python314Packages.tree-sitter-grammars.tree-sitter-rescript
- steelix
- tree-sitter-grammars.tree-sitter-rescript
