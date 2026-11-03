From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtractor: 1.6.4 -> 1.7.1
Date: Tue, 03 Nov 2026 05:58:18 +0000
Message-ID: <580974.c6596613145@nixpkgs.nixlore.dev>
In-Reply-To: <580974@nixpkgs.nixlore.dev>
References: <580974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580974#issuecomment-6596613145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103055818.xWdkyIB3M-h3Ucs9WGt6JEO0S6_oq2WIXapTOnQNRo8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580974`
Commit: [`9b30dd69daffe72baff21de945fd712295d19886`](https://github.com/NixOS/nixpkgs/commit/9b30dd69daffe72baff21de945fd712295d19886) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b30dd69daffe72baff21de945fd712295d19886..pull/580974/head))
Merge: [`579cb9c916413ff614e924318ed85d9258867f44`](https://github.com/NixOS/nixpkgs/commit/579cb9c916413ff614e924318ed85d9258867f44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41586317379/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3mijzxzy04nv1syar54bmsxygm00panq-qtractor-1.6.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5hlkrkbiw3k53ip13y1wahzcgkkkkb4-qtractor-1.6.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qtractor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qtractor
