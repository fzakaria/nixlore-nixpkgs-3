From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smartthings-local: 0.1.24 -> 0.1.27
Date: Thu, 26 Nov 2026 04:49:06 +0000
Message-ID: <592722.c7182929074@nixpkgs.nixlore.dev>
In-Reply-To: <592722@nixpkgs.nixlore.dev>
References: <592722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592722#issuecomment-7182929074
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126044906.-46epiTGFC8WeALJSXBqHXdmf6mryhPZkP_Iko4S3XI@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592722`
Commit: [`5a8a1bd502faecb920f610fa44a55a766c1c7359`](https://github.com/NixOS/nixpkgs/commit/5a8a1bd502faecb920f610fa44a55a766c1c7359) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a8a1bd502faecb920f610fa44a55a766c1c7359..pull/592722/head))
Merge: [`2b76410219ed59469f53aae00b662425dabe8e3e`](https://github.com/NixOS/nixpkgs/commit/2b76410219ed59469f53aae00b662425dabe8e3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45756513171/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/76wfc4kd53ac3bpqvhfnpa45gwrcznq0-python3.13-smartthings-local-0.1.25-dist \
  /nix/store/4ixy1qz95bfw31f6hpyphyb7qkbpqpyz-python3.14-mbillow-localthings-0.37.0 \
  /nix/store/4cpvh4awvl2czqdzr72q69xqr96hd57y-python3.14-smartthings-local-0.1.25 \
  /nix/store/aw2cffmccvpb9arz8gqls19243mlwx7h-python3.13-smartthings-local-0.1.25 \
  /nix/store/i44v60jbahv18af3bfw26zgqls0cmrw0-python3.14-smartthings-local-0.1.25-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fz6qx2idzrsmkfyv13ys75mjhkcdiri-python3.13-smartthings-local-0.1.25-dist \
  /nix/store/p9kzdzwp36q9mm78qaqi2pjawsyd7pss-python3.14-smartthings-local-0.1.25-dist \
  /nix/store/fi086qj737h2pqrw3yrhg113a91fy46x-python3.14-mbillow-localthings-0.37.0 \
  /nix/store/gc00rcg2z9mdiyfrl3yginzps0mmzfb4-python3.14-smartthings-local-0.1.25 \
  /nix/store/f851mq7893bard7yw8i38vclx8r39a5m-python3.13-smartthings-local-0.1.25
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.smartthings-local
- python313Packages.smartthings-local
- home-assistant-custom-components.localthings

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.smartthings-local
- python313Packages.smartthings-local
- home-assistant-custom-components.localthings

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.smartthings-local
- python314Packages.smartthings-local
