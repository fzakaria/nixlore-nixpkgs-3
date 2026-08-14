From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] meta-package-manager: init at 8.3.1
Date: Fri, 14 Aug 2026 06:50:21 +0000
Message-ID: <506145.c5290397195@nixpkgs.nixlore.dev>
In-Reply-To: <506145@nixpkgs.nixlore.dev>
References: <506145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506145#issuecomment-5290397195
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260814065021.Fb-aBs4QLt1tbwArqfOjYsm6QnkQqkEePvXAOkqrFZE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 506145`
Commit: [`97500b24a665c3434c50afb7fdf1dfcaf0bf1046`](https://github.com/NixOS/nixpkgs/commit/97500b24a665c3434c50afb7fdf1dfcaf0bf1046) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97500b24a665c3434c50afb7fdf1dfcaf0bf1046..pull/506145/head))
Merge: [`5ae6ce9a2c305a2cbcfbafced65c00ba7ec5b626`](https://github.com/NixOS/nixpkgs/commit/5ae6ce9a2c305a2cbcfbafced65c00ba7ec5b626)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31777378312/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/np5qcmg42q4lg9gsjd3l687f753rd0f1-python3.13-click-extra-8.8.1 \
  /nix/store/rahbhfsq0knj4iqhxzp0jpm0cr84n83b-python3.14-click-extra-8.8.1 \
  /nix/store/il02va8v6i8z3l1mb2jfqp8xl3jap1vx-python3.14-click-extra-8.8.1-dist \
  /nix/store/dpkhvnj7695nzknljbzkxh9hppabpjk6-meta-package-manager-7.6.1-dist \
  /nix/store/7460vwdgm1n38fvmyx2r931qajgwpvsl-python3.13-click-extra-8.8.1-dist \
  /nix/store/i4svnigrvdr7k5qvjam12m2zmadfvs7f-meta-package-manager-7.6.1 \
  /nix/store/m5ymvv65md8in6id45q0ang46gwccc4z-python3.14-extra-platforms-13.6.0-dist \
  /nix/store/7idypwzgjgndra3ixka4wm24m7hadar8-python3.14-extra-platforms-13.6.0 \
  /nix/store/n2lhg4ihwsgpdlxh3f7a28b6kfbkmff6-python3.13-extra-platforms-13.6.0-dist \
  /nix/store/fay631yvdkks2mj0nlfhbb3fw86kvlz6-python3.13-extra-platforms-13.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3m11f0zfv10f2pzx7gd15wfa72x7r5jm-meta-package-manager-7.6.1 \
  /nix/store/388jicvgr6vmz7wp8cdmcw3zlz632zhc-python3.14-extra-platforms-13.6.0-dist \
  /nix/store/xr7phmazkmp3xdpl3qrk64im8jmf22sl-python3.14-click-extra-8.8.1-dist \
  /nix/store/ccvss7ishaynyb6k2gxinh1yv23i05rx-python3.13-click-extra-8.8.1-dist \
  /nix/store/gmg2nv0z9na3615hsksagjsky061y4mh-python3.14-click-extra-8.8.1 \
  /nix/store/yn5ai307fhivcvamd41j19hzcb31garj-python3.13-click-extra-8.8.1 \
  /nix/store/43aa0rdbcjpw5gcgmady83cmnlz0fady-python3.14-extra-platforms-13.6.0 \
  /nix/store/p5saq8q82d63g11b0j5gjd9m0c0565nx-meta-package-manager-7.6.1-dist \
  /nix/store/0n65rlwvr14b54gmp5xc92jvhwa3pr32-python3.13-extra-platforms-13.6.0-dist \
  /nix/store/n2vdm82v3f4yh7p74zzvx5g08pjq08r1-python3.13-extra-platforms-13.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l524kh59lpmzl0z31sz509h134d3qnr9-python3.14-click-extra-8.8.1-dist \
  /nix/store/za3jjfavc482k2y74zpfb2ansq4fdvgc-python3.13-click-extra-8.8.1-dist \
  /nix/store/hvkfhm6r5csqprxvi7gxirqarfhxvyhr-meta-package-manager-7.6.1-dist \
  /nix/store/28rv10bs8qhns79n3ha9hwdn6hq1gq5r-python3.14-extra-platforms-13.6.0-dist \
  /nix/store/m0q8sbk0sak5nf3pvbvywy3m1zc0nba5-python3.14-extra-platforms-13.6.0 \
  /nix/store/fc4gpkkcmpaf3khnpjq7ip9yzbbikf11-python3.13-click-extra-8.8.1 \
  /nix/store/jra9sh5nwrs58wi9h3ndqj8mdc734lil-meta-package-manager-7.6.1 \
  /nix/store/2yyihr5mvvhzwixyrkcsxvr8lygpyhg2-python3.13-extra-platforms-13.6.0-dist \
  /nix/store/h6bzm2c67ls3d7bpkqggzx5iifflrwqr-python3.13-extra-platforms-13.6.0 \
  /nix/store/m7px8rd53p7cvn4wjgqln0z5q95dlqzj-python3.14-click-extra-8.8.1
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- meta-package-manager
- python313Packages.click-extra
- python313Packages.extra-platforms
- python314Packages.click-extra
- python314Packages.extra-platforms

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- meta-package-manager
- python313Packages.click-extra
- python313Packages.extra-platforms
- python314Packages.click-extra
- python314Packages.extra-platforms

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 5 packages built:

- meta-package-manager
- python313Packages.click-extra
- python313Packages.extra-platforms
- python314Packages.click-extra
- python314Packages.extra-platforms
