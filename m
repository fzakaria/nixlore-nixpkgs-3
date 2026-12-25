From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zluda: fix rust 1.100 build
Date: Fri, 25 Dec 2026 18:12:09 +0000
Message-ID: <607288.c8073134450@nixpkgs.nixlore.dev>
In-Reply-To: <607288@nixpkgs.nixlore.dev>
References: <607288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607288#issuecomment-8073134450
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607288`
Commit: [`f647fff393f38b5a0696cf93eb2ac0eb66f3cd5a`](https://github.com/NixOS/nixpkgs/commit/f647fff393f38b5a0696cf93eb2ac0eb66f3cd5a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f647fff393f38b5a0696cf93eb2ac0eb66f3cd5a..pull/607288/head))
Merge: [`40eb8d4c730bb98b9169accefc9a1cafe6f2575e`](https://github.com/NixOS/nixpkgs/commit/40eb8d4c730bb98b9169accefc9a1cafe6f2575e)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/51818196632/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/yyb5dknpkg61aq448b3b5fncwys1vb2j-zluda-6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zluda

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
