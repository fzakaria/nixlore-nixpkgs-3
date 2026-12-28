From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] rare: 1.12.0.237 -> 1.12.0.247
Date: Mon, 28 Dec 2026 14:12:51 +0000
Message-ID: <608504.c8153076187@nixpkgs.nixlore.dev>
In-Reply-To: <608504@nixpkgs.nixlore.dev>
References: <608504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608504#issuecomment-8153076187
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608504`
Commit: [`1b38ac527cffbc4e0f72187c5506dc9f3eafd5a6`](https://github.com/NixOS/nixpkgs/commit/1b38ac527cffbc4e0f72187c5506dc9f3eafd5a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b38ac527cffbc4e0f72187c5506dc9f3eafd5a6..pull/608504/head))
Merge: [`a31ba885afa9374ad64c60039387b57311198a82`](https://github.com/NixOS/nixpkgs/commit/a31ba885afa9374ad64c60039387b57311198a82)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/52311686889/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/42z6ja5bxxibndnff2hf3pbksvgj4h7v-rare-1.12.0.247 \
  /nix/store/jip2gb2bmvv0psic3gm4vl31rjaadhr3-rare-1.12.0.247-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/9k1gfvzwf68ra21r37adkw5wvvc2yjqk-rare-1.12.0.247 \
  /nix/store/c381ijglw7ak05sxmzyl7xp49f46gxdk-rare-1.12.0.247-dist
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rare

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rare
