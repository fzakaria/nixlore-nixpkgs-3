From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: fix build
Date: Fri, 25 Dec 2026 17:25:36 +0000
Message-ID: <607267.c8072235118@nixpkgs.nixlore.dev>
In-Reply-To: <607267@nixpkgs.nixlore.dev>
References: <607267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607267#issuecomment-8072235118
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 607267`
Commit: [`4f79413b2afd45380d615fe650e8a817b022b5f1`](https://github.com/NixOS/nixpkgs/commit/4f79413b2afd45380d615fe650e8a817b022b5f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4f79413b2afd45380d615fe650e8a817b022b5f1..pull/607267/head))
Merge: [`99c68a4ad5b92a3a02384d43c49d5ac72bb68b69`](https://github.com/NixOS/nixpkgs/commit/99c68a4ad5b92a3a02384d43c49d5ac72bb68b69)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/51810134279/attempts/5

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/zl1dyzs1kkic2bz0pis69jqx38wvkii2-mission-center-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/pj2vv986fsvj6dw322wr7s5qwmdfsh8v-mission-center-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mission-center

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mission-center

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
