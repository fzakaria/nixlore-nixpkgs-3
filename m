From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jx: 3.17.80 -> 3.17.155
Date: Fri, 30 Oct 2026 11:32:45 +0000
Message-ID: <560003.c6521621306@nixpkgs.nixlore.dev>
In-Reply-To: <560003@nixpkgs.nixlore.dev>
References: <560003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560003#issuecomment-6521621306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030113245.8cEJtf_AXXaQpzdQKqR59kPpp7xsad2rJ7FtaNKyKSk@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560003`
Commit: [`5c345fdfe9cb1e6ba87a203a0df5b5f5ada9fff0`](https://github.com/NixOS/nixpkgs/commit/5c345fdfe9cb1e6ba87a203a0df5b5f5ada9fff0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5c345fdfe9cb1e6ba87a203a0df5b5f5ada9fff0..pull/560003/head))
Merge: [`f7e668eb6f9de81a553ebcca40821d691f66457a`](https://github.com/NixOS/nixpkgs/commit/f7e668eb6f9de81a553ebcca40821d691f66457a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41048289366/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b949wag9ky1q4zr1sghjgb1agsbj667p-jx-3.17.120
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cmf51jgw17456bmv34gxj5nwbmydha7-jx-3.17.120
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jx
