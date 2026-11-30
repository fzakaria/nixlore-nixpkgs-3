From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.huawei-lte-api: 2.0.1 -> 3.2.2
Date: Mon, 30 Nov 2026 11:26:50 +0000
Message-ID: <595511.c7277035932@nixpkgs.nixlore.dev>
In-Reply-To: <595511@nixpkgs.nixlore.dev>
References: <595511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595511#issuecomment-7277035932
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130112650.nVQlacvY3vzic_okBu5q3tDzvW7KFbG4HOkw0lD2iN4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595511`
Commit: [`eb1ab5d389023bc41919bd12c8364cf570180e1e`](https://github.com/NixOS/nixpkgs/commit/eb1ab5d389023bc41919bd12c8364cf570180e1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb1ab5d389023bc41919bd12c8364cf570180e1e..pull/595511/head))
Merge: [`b4bb736991e11f5c3543086ba7c207b25bb0ce35`](https://github.com/NixOS/nixpkgs/commit/b4bb736991e11f5c3543086ba7c207b25bb0ce35)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46408537655/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64i1hsv2j7hbczrn25sl392k3m4wx9mh-python3.13-huawei-lte-api-3.0.0-dist \
  /nix/store/y92hb7vmacx7a4cax5n34jqi0yzir3vs-python3.14-huawei-lte-api-3.0.0-dist \
  /nix/store/m1bf8adhk8l01hx27ymrd1fb4m03810h-python3.13-huawei-lte-api-3.0.0 \
  /nix/store/5cfbf79ibplbyy67fhcjll1c30inn954-python3.14-huawei-lte-api-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mkly546z1zq8lz0h98pz9mxp839ykcy-python3.13-huawei-lte-api-3.0.0-dist \
  /nix/store/pksp0jyfqj0h1my2pdkwq8m7n70xsf48-python3.14-huawei-lte-api-3.0.0 \
  /nix/store/jmvbbqj06w4pvld42hd8jila8mzkm27x-python3.14-huawei-lte-api-3.0.0-dist \
  /nix/store/1v6cp2yw51d5ch596pkmifkj457qwzml-python3.13-huawei-lte-api-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mw4a9dj5lxy7y217rm614bxyz9h8ijvw-python3.14-huawei-lte-api-3.0.0-dist \
  /nix/store/a2d6dkk6rmspf807x0wxxdxl04lpgbhi-python3.13-huawei-lte-api-3.0.0-dist \
  /nix/store/zfz8c85sbywzn3g354s0cny4vsln3cjr-python3.14-huawei-lte-api-3.0.0 \
  /nix/store/jz6rjwxl9lqnsbi6klbxpp7z51v3jp2q-python3.13-huawei-lte-api-3.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.huawei_lte

  :white_check_mark: 2 packages built:

- python313Packages.huawei-lte-api
- python314Packages.huawei-lte-api

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.huawei_lte

  :white_check_mark: 2 packages built:

- python314Packages.huawei-lte-api
- python313Packages.huawei-lte-api

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.huawei-lte-api
- python314Packages.huawei-lte-api
