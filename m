From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valijson: 1.1.4 -> 1.1.6
Date: Tue, 24 Nov 2026 21:25:32 +0000
Message-ID: <592544.c7144912699@nixpkgs.nixlore.dev>
In-Reply-To: <592544@nixpkgs.nixlore.dev>
References: <592544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592544#issuecomment-7144912699
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124212532.FRtjx0cHp3JTg3hK85joVureWvh5GdbsI0ns7YvoKq4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592544`
Commit: [`2a9e8726a278fce07b977089545d328cde0292f0`](https://github.com/NixOS/nixpkgs/commit/2a9e8726a278fce07b977089545d328cde0292f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a9e8726a278fce07b977089545d328cde0292f0..pull/592544/head))
Merge: [`03f04d03db267416fd74d956babfb9f58f563aee`](https://github.com/NixOS/nixpkgs/commit/03f04d03db267416fd74d956babfb9f58f563aee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45486179677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mxlk4wljk21dvq170i79s25hlx8xdxx7-falco-0.45.2 \
  /nix/store/xgfdmh8f22vskany7b5zlpsxsxpaaxcl-hyperspeedcube-1.0.12 \
  /nix/store/li12pdspibpwx3slvmg9p4w9rdznxl25-valijson-1.1.5 \
  /nix/store/7crinax226rig0j2gc135j46cxakgn54-vulkan-tools-lunarg-1.4.363.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxgwj0lm6zdbck3dknimhd2iwr1xcxri-falco-0.45.2 \
  /nix/store/cddl4hb6xvbgrp7kcam4ypff6b5s9cyl-valijson-1.1.5 \
  /nix/store/x7228kr4h3037bdwgyz5mwwipdqs05gr-vulkan-tools-lunarg-1.4.363.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pnv5ish4w3rb1nz3rjj3in1vk9kr53bi-valijson-1.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- valijson
- falco
- vulkan-tools-lunarg
- hyperspeedcube

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- valijson
- falco
- vulkan-tools-lunarg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- valijson
