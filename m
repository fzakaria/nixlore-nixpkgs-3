From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontc: 0.6.0 -> 3.0.0
Date: Sat, 14 Nov 2026 08:44:16 +0000
Message-ID: <587798.c6874719643@nixpkgs.nixlore.dev>
In-Reply-To: <587798@nixpkgs.nixlore.dev>
References: <587798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587798#issuecomment-6874719643
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114084416.dED3h46CENH-EFbNRRT1D9b6Yy9k2x4H9-UW0I6L4zc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587798`
Commit: [`7741e27cf5dca4285c596b5324cd50e62bfb279a`](https://github.com/NixOS/nixpkgs/commit/7741e27cf5dca4285c596b5324cd50e62bfb279a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7741e27cf5dca4285c596b5324cd50e62bfb279a..pull/587798/head))
Merge: [`6ab1564b44d5e39ea7aaa5d1875f2d3f2ed37264`](https://github.com/NixOS/nixpkgs/commit/6ab1564b44d5e39ea7aaa5d1875f2d3f2ed37264)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43576308740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d8cr6ig5fllrk26kg0panadp21x4fiv8-fontc-2.0.1 \
  /nix/store/7vgpnlpi8lfwppblpm0f8ifbzs3m3rw9-googlesans-code-7.001
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qifcqyv3azq4i4r9ivmz79lbv3zb49g2-fontc-2.0.1 \
  /nix/store/za8n6mqxyl84nc04pgspaabdhwvynviz-googlesans-code-7.001
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7019kiy1073bqj3wxdxyffkhm93kyzhb-googlesans-code-7.001 \
  /nix/store/jx6w0m8v7npadp92a86zd0r2pza7cacf-fontc-2.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- fontc
- googlesans-code
