From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.phonors: 0.5.0 -> 0.10.0
Date: Wed, 21 Oct 2026 23:35:16 +0000
Message-ID: <567467.c6328952328@nixpkgs.nixlore.dev>
In-Reply-To: <567467@nixpkgs.nixlore.dev>
References: <567467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567467#issuecomment-6328952328
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021233516.vrdSD99l-dxo7dAP30OwjHXs4Te0O6Qx6j9lWJWVhGE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 567467`
Commit: [`f3f1cd688ecdbef461922f27a8adc6613bffb00a`](https://github.com/NixOS/nixpkgs/commit/f3f1cd688ecdbef461922f27a8adc6613bffb00a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3f1cd688ecdbef461922f27a8adc6613bffb00a..pull/567467/head))
Merge: [`24d83017c8d27505ac75aef7915a05fe8cb12454`](https://github.com/NixOS/nixpkgs/commit/24d83017c8d27505ac75aef7915a05fe8cb12454)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39692621683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xagzv4fj07jf0kd20psh4qggaq6jgprh-python3.13-phonors-0.6.0-dist \
  /nix/store/f9cc2ncfgrxr1b8izgnl79frs0fmxr0y-python3.13-phonors-0.6.0 \
  /nix/store/25cj36k2p1jn3vl51mpijba4c3hgmwbn-python3.14-phonors-0.6.0 \
  /nix/store/42vdc7sfszbn0nwyxsn8a0zyrkbllh2r-python3.14-phonors-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j0l2whfiha1l65avc769c5zxsn1bx3p0-python3.14-phonors-0.6.0-dist \
  /nix/store/x1g8zyr472saxwblcam6npgpvxnn6qk6-python3.13-phonopy-4.7.2 \
  /nix/store/jfih0yl8m767yqbdy9ihs5k6y55319rl-python3.14-phonopy-4.7.2 \
  /nix/store/16342nx6a0w86bnn6p781qgndl9d40vr-python3.14-phonopy-4.7.2-dist \
  /nix/store/nygb9c5pwwrx643msax8dpd08r04gd8h-python3.13-phonors-0.6.0 \
  /nix/store/5a2nl3r82kbgnm96nnrp6xv4szyi9h58-python3.14-phonors-0.6.0 \
  /nix/store/y3zi528yvcg6sc6hgb146r0wgnay568a-python3.13-phonopy-4.7.2-dist \
  /nix/store/8inzxbv2aasbmsvs94fqbzbfqv05l0gk-python3.13-phonors-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vflcarfw08h1cgfn24rylf29i6gag29a-python3.13-phonors-0.6.0 \
  /nix/store/2g3qmiazmr029zdkbvi64adhzs4ys5a1-python3.13-phonors-0.6.0-dist \
  /nix/store/mi610rxf7jlbibgaawfzzk9x11ifxrwh-python3.14-phonors-0.6.0 \
  /nix/store/n3kwal84lyv7b1ab1vfcnhg8zh4078b3-python3.14-phonors-0.6.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.phonopy
- python314Packages.phonopy
- python313Packages.atomman
- python314Packages.atomman

  :white_check_mark: 2 packages built:

- python313Packages.phonors
- python314Packages.phonors

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.atomman
- python314Packages.atomman

  :white_check_mark: 4 packages built:

- python313Packages.phonors
- python313Packages.phonopy
- python314Packages.phonopy
- python314Packages.phonors

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.atomman
- python313Packages.phonopy
- python314Packages.atomman
- python314Packages.phonopy

  :white_check_mark: 2 packages built:

- python313Packages.phonors
- python314Packages.phonors
