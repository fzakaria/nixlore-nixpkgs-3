From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.alexapy: 1.35.0 -> 1.40.2
Date: Tue, 24 Nov 2026 06:03:07 +0000
Message-ID: <592249.c7123528617@nixpkgs.nixlore.dev>
In-Reply-To: <592249@nixpkgs.nixlore.dev>
References: <592249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592249#issuecomment-7123528617
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124060307.vtqv8BUfwUuKjI7pYfVQJc9fDVA2BtY1RE-M6hy7yIc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592249`
Commit: [`ea54a351e304294ff000b97dae32e3b9da1680db`](https://github.com/NixOS/nixpkgs/commit/ea54a351e304294ff000b97dae32e3b9da1680db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea54a351e304294ff000b97dae32e3b9da1680db..pull/592249/head))
Merge: [`b95b36e403557f642a88bc9a34488367e45c036c`](https://github.com/NixOS/nixpkgs/commit/b95b36e403557f642a88bc9a34488367e45c036c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45335482729/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8pgzrdnrlzwffg9wc22f8m96lq228iqa-python3.14-alexapy-1.37.1 \
  /nix/store/vbd06nnz4d73km6181qb5qiabq8xfnjf-python3.13-alexapy-1.37.1-dist \
  /nix/store/w2449wxfc8swpr0xkgcgqm7pjy1vg0mn-python3.14-alexapy-1.37.1-dist \
  /nix/store/89vc3bdlxa6yxqm77ddad4n6yxl47dxf-python3.13-alexapy-1.37.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hxi7l0a5m4w74ikx43l6j2sz7v5r5s65-python3.13-alexapy-1.37.1-dist \
  /nix/store/3cw638f3bk6b9xr0yd28az6k5jhcyl63-python3.13-alexapy-1.37.1 \
  /nix/store/hdw797n4ijjv2jfg6d8bqdr0fsirqgql-python3.14-alexapy-1.37.1-dist \
  /nix/store/dsgdghw8fq99ss106is0h159jqk0nj8h-python3.14-alexapy-1.37.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41ny4r4xh6v5j705m9nclyap4h78kxms-python3.14-alexapy-1.37.1-dist \
  /nix/store/wk416z1ab0kb9wnvzdgbcvrvp96prhld-python3.13-alexapy-1.37.1 \
  /nix/store/7ymjx9x2lainrx9yg1b8d0f26qpl31i4-python3.14-alexapy-1.37.1 \
  /nix/store/0nn5my3j0snr933mhg3d5rshykr4hqzg-python3.13-alexapy-1.37.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.alexapy
- python313Packages.alexapy

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.alexapy
- python313Packages.alexapy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.alexapy
- python314Packages.alexapy
