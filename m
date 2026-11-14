From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alibuild: 1.17.48 -> 2.0.8
Date: Sat, 14 Nov 2026 08:52:02 +0000
Message-ID: <587728.c6874805370@nixpkgs.nixlore.dev>
In-Reply-To: <587728@nixpkgs.nixlore.dev>
References: <587728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587728#issuecomment-6874805370
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114085202.6pjjPKk9VBRney1ETSxBqnzYsZu08o2L9YO2xNBieuw@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587728`
Commit: [`cf79b67f2378f760933e76914132f18dd496f5b9`](https://github.com/NixOS/nixpkgs/commit/cf79b67f2378f760933e76914132f18dd496f5b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf79b67f2378f760933e76914132f18dd496f5b9..pull/587728/head))
Merge: [`d3c06e4d98ee86ef2416eaef5db94b3636f9d8c3`](https://github.com/NixOS/nixpkgs/commit/d3c06e4d98ee86ef2416eaef5db94b3636f9d8c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43577418471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lc44wx2bfdnz7r1cxkqybn2xgycxac38-alibuild-2.0.4-dist \
  /nix/store/bmq1kxjz28a89d2arwfc2lq6mmafg9c1-alibuild-2.0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w4yb1jffp85l6xcvdpq84dqr7wjbg32s-alibuild-2.0.4 \
  /nix/store/q2xnp4gxqrclnf6n3pxxl48xxkz7hrz9-alibuild-2.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hq51d5srckdsj4sr1n3b0fnnxx6hzq64-alibuild-2.0.4 \
  /nix/store/sh4s5k3abr2igdvm81w610flhjil1nkd-alibuild-2.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alibuild

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alibuild

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alibuild
