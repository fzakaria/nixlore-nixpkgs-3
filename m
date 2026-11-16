From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 3.27.1 -> 3.27.3
Date: Mon, 16 Nov 2026 21:54:50 +0000
Message-ID: <589105.c6930544311@nixpkgs.nixlore.dev>
In-Reply-To: <589105@nixpkgs.nixlore.dev>
References: <589105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589105#issuecomment-6930544311
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116215450.LKXm-wIsKlJKKWfDocNQtdK-TbXEmWoZLXCfQV1iO5w@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589105`
Commit: [`f45f6a29187deab419d7fa08502bc70ceb1c4cb3`](https://github.com/NixOS/nixpkgs/commit/f45f6a29187deab419d7fa08502bc70ceb1c4cb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f45f6a29187deab419d7fa08502bc70ceb1c4cb3..pull/589105/head))
Merge: [`b1ad93dc814b668a50f18b12ec43af5c52e2d2d3`](https://github.com/NixOS/nixpkgs/commit/b1ad93dc814b668a50f18b12ec43af5c52e2d2d3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43961257528/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jqg5cxgnrvskkcwj1wazxmjamy09cn53-protonmail-bridge-3.27.2 \
  /nix/store/pnvnxgph1jblgyr39q629hnwd3qv3iyz-protonmail-bridge-gui-3.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vn0kxdbkwhpl0r4bk9g26y7pdrcgqfb7-protonmail-bridge-gui-3.27.2 \
  /nix/store/5dl41y66b9iz67hnlglnkycznihv092p-protonmail-bridge-3.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/35kb8dzbw2d046msb4465i357fzqxbd3-protonmail-bridge-3.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- protonmail-bridge
- protonmail-bridge-gui

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- protonmail-bridge
- protonmail-bridge-gui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- protonmail-bridge
