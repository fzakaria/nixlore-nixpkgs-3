From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi-aws: 7.43.0 -> 7.58.0
Date: Sat, 31 Oct 2026 07:57:45 +0000
Message-ID: <508848.c6540877758@nixpkgs.nixlore.dev>
In-Reply-To: <508848@nixpkgs.nixlore.dev>
References: <508848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508848#issuecomment-6540877758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031075745.nT6UcY8YI3dRAc3stiZFQFrqen_2UZxLiAjPOY7ado8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 508848`
Commit: [`b5a46685eed620d28ad5e72aa7fbd5774117283c`](https://github.com/NixOS/nixpkgs/commit/b5a46685eed620d28ad5e72aa7fbd5774117283c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5a46685eed620d28ad5e72aa7fbd5774117283c..pull/508848/head))
Merge: [`6031845eb711f435c51739437c777cafff041a6d`](https://github.com/NixOS/nixpkgs/commit/6031845eb711f435c51739437c777cafff041a6d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180797572/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6bw20vl814x07dy6m99mp36rkhf7yihy-python3.14-pulumi-aws-7.51.1 \
  /nix/store/dxy0a0qr10bc7z4hcw654dw1yj8dq7k2-python3.13-pulumi-aws-7.51.1 \
  /nix/store/qpm83h32sy00crh0nln76dfmaw3b48ay-python3.13-pulumi-aws-7.51.1-dist \
  /nix/store/ac99i5pn0cnfkf1i8i1qsdr95nwba7hm-python3.14-pulumi-aws-7.51.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5jn5zxmqm9kp12j1hw55gmy31bwdf20-python3.14-pulumi-aws-7.51.1 \
  /nix/store/jd774jvpg1y7c496agkshpllnwz5pznj-python3.13-pulumi-aws-7.51.1-dist \
  /nix/store/snnifxfs0p4n0ikiaf69hrcw06yqqbp1-python3.13-pulumi-aws-7.51.1 \
  /nix/store/620cpzsc4bv2cr7k0v495jj2mxa09mzc-python3.14-pulumi-aws-7.51.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfgw7b412dkk4490wirdmz1db7fv0hkj-python3.14-pulumi-aws-7.51.1-dist \
  /nix/store/fk19k1rfaxsnnglgnghv0n82iw3i4gm5-python3.13-pulumi-aws-7.51.1 \
  /nix/store/1zih7qmvkbpa8rs91bz4ww4akljnsvjm-python3.13-pulumi-aws-7.51.1-dist \
  /nix/store/gm3yryxxi57jdba5r34prrkd9x56wq9f-python3.14-pulumi-aws-7.51.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pulumi-aws
- python313Packages.pulumi-aws

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pulumi-aws
- python313Packages.pulumi-aws

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pulumi-aws
- python314Packages.pulumi-aws
