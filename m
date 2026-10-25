From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.sumneko.lua: 3.19.1 -> 3.19.4
Date: Sun, 25 Oct 2026 02:40:36 +0000
Message-ID: <576648.c6392563174@nixpkgs.nixlore.dev>
In-Reply-To: <576648@nixpkgs.nixlore.dev>
References: <576648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576648#issuecomment-6392563174
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025024036.K-8vLoe1iqjJ-DoL0M0kyfT2yr4-sQsfRWmebhO7TA0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576648`
Commit: [`89036e4cbdd53ebbe12ceb85f6a27505a25a3644`](https://github.com/NixOS/nixpkgs/commit/89036e4cbdd53ebbe12ceb85f6a27505a25a3644) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89036e4cbdd53ebbe12ceb85f6a27505a25a3644..pull/576648/head))
Merge: [`c51bcf0a9f8d2fe703ae2998ca63a3b2f3807759`](https://github.com/NixOS/nixpkgs/commit/c51bcf0a9f8d2fe703ae2998ca63a3b2f3807759)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155054575/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/silrl54hcnallnzn1pcjhwrksf6lmhy1-vscode-extension-sumneko-lua-3.19.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7lrwhwgjyphf4jwb4nggm6fgsjmk7ml0-vscode-extension-sumneko-lua-3.19.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xsfy2gll8n5ggiv136asyn5qigfbk2kj-vscode-extension-sumneko-lua-3.19.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.sumneko.lua

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.sumneko.lua

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vscode-extensions.sumneko.lua
