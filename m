From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-frontdoor: 1.2.0 -> 2.1.0
Date: Fri, 30 Oct 2026 23:22:16 +0000
Message-ID: <537302.c6535603175@nixpkgs.nixlore.dev>
In-Reply-To: <537302@nixpkgs.nixlore.dev>
References: <537302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537302#issuecomment-6535603175
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030232216.GE3D5YGMcSL8-l7FHVo_4VRHm5grRJXHrCB_fAOaZuM@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537302 --eval local`
Commit: [`32e0ec1304012fe36e33a3cd713f9f0f1e8e1084`](https://github.com/NixOS/nixpkgs/commit/32e0ec1304012fe36e33a3cd713f9f0f1e8e1084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/32e0ec1304012fe36e33a3cd713f9f0f1e8e1084..pull/537302/head))
Merge: [`632dff4472096beb418ceab6f0cba0d9f2465f9a`](https://github.com/NixOS/nixpkgs/commit/632dff4472096beb418ceab6f0cba0d9f2465f9a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41141649500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8g6ym2w2rq3sgncd9psm893jlipslz76-python3.14-azure-mgmt-frontdoor-2.0.0-dist \
  /nix/store/14d8n73zwfncl3zf6h1adshv77xh063a-python3.13-azure-mgmt-frontdoor-2.0.0 \
  /nix/store/gg56a3avqrzrc16s7dk9l3g5p044gcan-python3.13-azure-mgmt-frontdoor-2.0.0-dist \
  /nix/store/xjprx9xr1b9rva3y9m218ahn7l2ilcgm-python3.14-azure-mgmt-frontdoor-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0baixdahakg623flwa59ihnlzdihwzag-python3.14-azure-mgmt-frontdoor-2.0.0-dist \
  /nix/store/8zx25fj067iz8w9g1dsjc610md47c2sn-python3.14-azure-mgmt-frontdoor-2.0.0 \
  /nix/store/b5m9irz0ycfhgplp0jb52zlnxixnff40-python3.13-azure-mgmt-frontdoor-2.0.0 \
  /nix/store/6b62gywvj507gi13568w76kafj1k2zwm-python3.13-azure-mgmt-frontdoor-2.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f44z85i807g0cf8mvym7bk6h6sarb85s-python3.14-azure-mgmt-frontdoor-2.0.0 \
  /nix/store/03j7405z3p3s3gl9h21pq06mp7n7jxgb-python3.13-azure-mgmt-frontdoor-2.0.0-dist \
  /nix/store/dasj3fkrnp4bznd3qdknn6vjn27nxqml-python3.14-azure-mgmt-frontdoor-2.0.0-dist \
  /nix/store/mx7jlchhwklrdj2v5qx4f4j3ymx0mq7g-python3.13-azure-mgmt-frontdoor-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-frontdoor
- python314Packages.azure-mgmt-frontdoor
