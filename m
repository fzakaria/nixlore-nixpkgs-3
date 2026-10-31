From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars.tree-sitter-pod: 1.0.0-unstable-2026-03-23 -> 1.1.0-unstable-2026-12-20
Date: Sat, 31 Oct 2026 04:39:32 +0000
Message-ID: <519618.c6539111001@nixpkgs.nixlore.dev>
In-Reply-To: <519618@nixpkgs.nixlore.dev>
References: <519618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519618#issuecomment-6539111001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031043932.P5NkQ24uZ6SxeEwQVnkKspSsiX_9Ao7WoXUHDxaWEZk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 519618 --eval local`
Commit: [`1056b0cf8b5645e2b62da5fca1da21bb68a0d62d`](https://github.com/NixOS/nixpkgs/commit/1056b0cf8b5645e2b62da5fca1da21bb68a0d62d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1056b0cf8b5645e2b62da5fca1da21bb68a0d62d..pull/519618/head))
Merge: [`576d94fc47ca61e527f41d63ce8b56bf5a3f1ef2`](https://github.com/NixOS/nixpkgs/commit/576d94fc47ca61e527f41d63ce8b56bf5a3f1ef2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41167507035/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3c3xxxp1xi6jfshb3nmq84hcq3xn8bah-python3.14-tree-sitter-pod-1.1.0+unstable20260531-dist \
  /nix/store/xcbir5xhwlmnvw8v8ajyngyvc6fj45cd-python3.13-tree-sitter-pod-1.1.0+unstable20260531 \
  /nix/store/w54w3c4ghywb344pb3z9kmr84pcg9m6q-python3.14-tree-sitter-pod-1.1.0+unstable20260531 \
  /nix/store/28mmha62r916c6dxhabljnfcx1rzp3hp-tree-sitter-pod-1.1.0-unstable-2026-05-31 \
  /nix/store/dgixh2jczwca60lrvxks0m507pyq00qd-diffsitter-0.8.4 \
  /nix/store/x5yhkgzszslaq0y6gzx2vy4jqrplkiz2-steelix-0-unstable-2026-10-18 \
  /nix/store/r8zxfmsmmxjhaxlskjzlzz6m5cbbayqc-evil-helix-20250915 \
  /nix/store/d1p563y07mj2nc3h67ffm58yg29zhk8g-helix-25.07.1 \
  /nix/store/qbl6shrf54rcklaxlzb3f5wgc1ja68yj-python3.13-tree-sitter-pod-1.1.0+unstable20260531-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pdfw8425rdc1gxx9mhj6yzbk1hgd1iyn-tree-sitter-pod-1.1.0-unstable-2026-05-31 \
  /nix/store/f6rqh4pz2lmb9b55xh4k1zg5n61z295x-python3.13-tree-sitter-pod-1.1.0+unstable20260531 \
  /nix/store/758bqxs6il4s55j1rc9kfyphpvzipvzr-steelix-0-unstable-2026-10-18 \
  /nix/store/3bfg1fb7aywc3bqv6gh8jacqfjmm8wpn-evil-helix-20250915 \
  /nix/store/rr6ghwwpf2kyxb8jlbikn55filg513kg-python3.14-tree-sitter-pod-1.1.0+unstable20260531-dist \
  /nix/store/96sbi4nybdrnmrbv8g7hkngffzpmj3rk-python3.14-tree-sitter-pod-1.1.0+unstable20260531 \
  /nix/store/0d4avadicyj45r851fi4d1ijnyn8df9l-helix-25.07.1 \
  /nix/store/wi3cy9nn1y9lswikq85hgic46ii4iqhs-python3.13-tree-sitter-pod-1.1.0+unstable20260531-dist \
  /nix/store/j7rvdi8zs75nmbd1xwm4wr51xkaiddn2-diffsitter-0.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bbjag68hv2x5ncdrr6pl3piz7p0wd3mb-helix-25.07.1 \
  /nix/store/z43hdyvja5p1dbxw6jsvis39cwjd3mdb-steelix-0-unstable-2026-10-18 \
  /nix/store/yp4mi8ym4a34vsw5lhbf39v385dpzxig-evil-helix-20250915 \
  /nix/store/jfrgs4wbnxvg70ivjz32k0jlpya5rqa7-python3.14-tree-sitter-pod-1.1.0+unstable20260531 \
  /nix/store/pldpb7ijzyijzhvagkjvdq3pncaqq08j-diffsitter-0.8.4 \
  /nix/store/sixdqz2l2x7c25j09av0i3n9z1zz8jjw-python3.13-tree-sitter-pod-1.1.0+unstable20260531-dist \
  /nix/store/6p76q10pjwq8qb3lnf6whdxgs8hlhd3p-python3.13-tree-sitter-pod-1.1.0+unstable20260531 \
  /nix/store/7crbn6zaigww81nl5rk9sbg4d358n15i-tree-sitter-pod-1.1.0-unstable-2026-05-31 \
  /nix/store/b80bknml8491p6myxp1fgw8w2ja2drgp-python3.14-tree-sitter-pod-1.1.0+unstable20260531-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- steelix
- tree-sitter-grammars.tree-sitter-pod
- python313Packages.tree-sitter-grammars.tree-sitter-pod
- python314Packages.tree-sitter-grammars.tree-sitter-pod

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- evil-helix
- helix
- diffsitter
- steelix
- tree-sitter-grammars.tree-sitter-pod
- python313Packages.tree-sitter-grammars.tree-sitter-pod
- python314Packages.tree-sitter-grammars.tree-sitter-pod

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- diffsitter
- evil-helix
- helix
- python313Packages.tree-sitter-grammars.tree-sitter-pod
- python314Packages.tree-sitter-grammars.tree-sitter-pod
- steelix
- tree-sitter-grammars.tree-sitter-pod
