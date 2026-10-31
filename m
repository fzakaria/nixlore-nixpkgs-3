From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-repo2docker: 2025.12.0 -> 2026.12.0
Date: Sat, 31 Oct 2026 05:36:06 +0000
Message-ID: <514893.c6539630754@nixpkgs.nixlore.dev>
In-Reply-To: <514893@nixpkgs.nixlore.dev>
References: <514893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514893#issuecomment-6539630754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031053606.CNuV4FHFCIDfavEAcWaaRgCVd3CN0JtLfWyvharClyc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 514893 --eval local`
Commit: [`dc97f1f242a87ef66f7bcb3175d318fd495d582f`](https://github.com/NixOS/nixpkgs/commit/dc97f1f242a87ef66f7bcb3175d318fd495d582f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc97f1f242a87ef66f7bcb3175d318fd495d582f..pull/514893/head))
Merge: [`4d0aa13c01c51aebda206288292ecf32e78b9493`](https://github.com/NixOS/nixpkgs/commit/4d0aa13c01c51aebda206288292ecf32e78b9493)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41171761069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c77jaw247abwvqdyk4mfy32k1ybizbvy-python3.13-jupyter-repo2docker-2026.04.0 \
  /nix/store/qvd5p60fn0h5b9ghfbkq92787kralk8v-python3.13-jupyter-repo2docker-2026.04.0-dist \
  /nix/store/w7saqbrflv96hp61xlmr0lwv60zfhhfk-python3.14-jupyter-repo2docker-2026.04.0-dist \
  /nix/store/kn52im6x8j4s2w9i2hgl3wcvx3isjx1m-python3.14-jupyter-repo2docker-2026.04.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6n5zlikx2p5348p69dnqiqjxx8b9c5lf-python3.14-jupyter-repo2docker-2026.04.0 \
  /nix/store/56v6yc7l6fk9x9b0drlgw8xwxq846sa8-python3.13-jupyter-repo2docker-2026.04.0-dist \
  /nix/store/mxs5xbhl8hhyn4b65j3jfd33wwli1fqd-python3.13-jupyter-repo2docker-2026.04.0 \
  /nix/store/0hmny1fx1gyin9g7bdk68s38xn3ygsvz-python3.14-jupyter-repo2docker-2026.04.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/knp95y1wjl3j169ravkm1590pa357cs7-python3.14-jupyter-repo2docker-2026.04.0 \
  /nix/store/vpfd65642qlhbajsfc7r8c606iiwbjyi-python3.14-jupyter-repo2docker-2026.04.0-dist \
  /nix/store/27jjgl4s5sxaa284k4y6vca1394wm5lv-python3.13-jupyter-repo2docker-2026.04.0-dist \
  /nix/store/2mvs7k6vmah4ilpiw7wxj6i7l9h9s07c-python3.13-jupyter-repo2docker-2026.04.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.jupyter-repo2docker
- python313Packages.jupyter-repo2docker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
