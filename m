From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mstflint: 4.37.0-1 -> 4.38.1-1
Date: Fri, 30 Oct 2026 10:38:08 +0000
Message-ID: <564317.c6520677210@nixpkgs.nixlore.dev>
In-Reply-To: <564317@nixpkgs.nixlore.dev>
References: <564317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564317#issuecomment-6520677210
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030103808.ama5CRE80aC0Acr_7hvOJIz2ganm1XUsyhx31Wxa600@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 564317`
Commit: [`d86dd343752948a5a96635107a2f31f4d88642e5`](https://github.com/NixOS/nixpkgs/commit/d86dd343752948a5a96635107a2f31f4d88642e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d86dd343752948a5a96635107a2f31f4d88642e5..pull/564317/head))
Merge: [`0522c7f7851b58f14f27cf57629159494716bba7`](https://github.com/NixOS/nixpkgs/commit/0522c7f7851b58f14f27cf57629159494716bba7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41041133454/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/41140iahbjwzcdshacdcn62bp6j19p81-mstflint_access-4.37.0-1.1 \
  /nix/store/mzldzy148qfl1kv610n89dw6q76555pd-mstflint_access-4.37.0-1.1 \
  /nix/store/qifhdz0l2gcwsi0037ifbyhhan1rvbf9-mstflint_access-4.37.0-1.1 \
  /nix/store/m0m1i2wp1y9g8dki5a664ay465jnv1nb-mstflint_access-4.37.0-1.1 \
  /nix/store/4xknxhvad1n2g1vpdy4f69dlra4ssydp-mstflint_access-4.37.0-1.1 \
  /nix/store/5msv9hkz3ysxg7kj9xpajnvnllqvgp5q-mstflint_access-4.37.0-1.1 \
  /nix/store/87c8jvkh61cmcyh4c5262k460vcc4ygs-mstflint_access-4.37.0-1.1 \
  /nix/store/q0sw0v55h3wcqqx6xn69g13yy8bhms5q-mstflint-4.37.0-1.1 \
  /nix/store/hx5a5dc1vvinsfscyj86nl1wlhlzy83y-mstflint_access-4.37.0-1.1 \
  /nix/store/sz90yszy13p8f42rb32ifxqamhcz7hil-mstflint_access-4.37.0-1.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1w089b4af06s0wjga1cks2x0caf86jdn-mstflint-4.37.0-1.1 \
  /nix/store/c237rp95x1idihcypmfy8m2jym7a2z71-mstflint_access-4.37.0-1.1 \
  /nix/store/34r8sl077pldxq01gjvca8z05grjp8aq-mstflint_access-4.37.0-1.1 \
  /nix/store/iwyqizgd0nqhsy3mc7d13p85j294xsl5-mstflint_access-4.37.0-1.1 \
  /nix/store/f6dhbz5z382qbycjsjj791gnnkmshz1d-mstflint_access-4.37.0-1.1 \
  /nix/store/svmhh250h8mrchm4r45j56822bg0rr26-mstflint_access-4.37.0-1.1 \
  /nix/store/gvqs357spqxkijgl2ccmmnbdfbs9xjgm-mstflint_access-4.37.0-1.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.mstflint_access
- linuxKernel.packages.linux_5_15.mstflint_access

  :white_check_mark: 10 packages built:

- linuxPackages.mstflint_access (linuxKernel.packages.linux_6_18.mstflint_access)
- linuxKernel.packages.linux_6_1.mstflint_access
- linuxKernel.packages.linux_6_6.mstflint_access
- linuxPackages_xanmod.mstflint_access (linuxKernel.packages.linux_xanmod.mstflint_access)
- linuxKernel.packages.linux_6_12.mstflint_access
- linuxKernel.packages.linux_7_2.mstflint_access
- linuxPackages_zen.mstflint_access (linuxKernel.packages.linux_zen.mstflint_access)
- linuxPackages_xanmod_stable.mstflint_access (linuxKernel.packages.linux_xanmod_latest.mstflint_access, linuxPackages_xanmod_latest.mstflint_access)
- linuxPackages_latest.mstflint_access
- mstflint

---
### `aarch64-linux`

  :fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- linuxKernel.packages.linux_5_10.mstflint_access
- linuxKernel.packages.linux_5_15.mstflint_access

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_6_1.mstflint_access
- linuxKernel.packages.linux_6_6.mstflint_access
- linuxPackages.mstflint_access (linuxKernel.packages.linux_6_18.mstflint_access)
- linuxKernel.packages.linux_6_12.mstflint_access
- linuxPackages_latest.mstflint_access
- linuxKernel.packages.linux_7_2.mstflint_access
- mstflint
