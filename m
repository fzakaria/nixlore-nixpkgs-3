From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: 5.6.3 -> 5.14.2
Date: Tue, 03 Nov 2026 08:03:03 +0000
Message-ID: <581869.c6598477308@nixpkgs.nixlore.dev>
In-Reply-To: <581869@nixpkgs.nixlore.dev>
References: <581869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581869#issuecomment-6598477308
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261103080303.6M_zd-H9WTxGZncAv8WapD_kKGawJAJm4IWwtpcRvqQ@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581869`
Commit: [`f78535f4ce88dd1075ca7d2a337d040dcf8b0eb0`](https://github.com/NixOS/nixpkgs/commit/f78535f4ce88dd1075ca7d2a337d040dcf8b0eb0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f78535f4ce88dd1075ca7d2a337d040dcf8b0eb0..pull/581869/head))
Merge: [`f14c0504762e87d8b43100a76e6c37e0113a16d1`](https://github.com/NixOS/nixpkgs/commit/f14c0504762e87d8b43100a76e6c37e0113a16d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41598350589/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/996awqm44w6px933ygkpzrgyf65qn759-unpoller-5.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3p6cpc6mg1ikglx86gb0xh2gj065n7fd-unpoller-5.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- unpoller

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- unpoller

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- unpoller
