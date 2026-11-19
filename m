From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-js-debug: 1.140.0 -> 1.151.0
Date: Thu, 19 Nov 2026 00:07:09 +0000
Message-ID: <589348.c6995404878@nixpkgs.nixlore.dev>
In-Reply-To: <589348@nixpkgs.nixlore.dev>
References: <589348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589348#issuecomment-6995404878
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119000709.kuY51Va9ngzFRhdy7u2gMBJK6tOQCdkzsoRWlUCr8ts@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589348`
Commit: [`d278d2a1291210bbdb60a83651efdbaa217c7cdc`](https://github.com/NixOS/nixpkgs/commit/d278d2a1291210bbdb60a83651efdbaa217c7cdc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d278d2a1291210bbdb60a83651efdbaa217c7cdc..pull/589348/head))
Merge: [`67ca66da1cc0b3a6a64b8d32b793d44b8385cc28`](https://github.com/NixOS/nixpkgs/commit/67ca66da1cc0b3a6a64b8d32b793d44b8385cc28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44417946180/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9rx8x21wccszz0d5lqvvccdvbnly319p-vscode-js-debug-1.140.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7igajkfb1q3dna6zhmhlshbvq2d5mw8n-vscode-js-debug-1.140.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wpix3s9pgkh3ipv3xxp464sq8kmrf18k-vscode-js-debug-1.140.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-js-debug

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-js-debug

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-js-debug
