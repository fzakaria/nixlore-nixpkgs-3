From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n-task-runner-launcher: 1.5.1 -> 1.6.2
Date: Wed, 11 Nov 2026 11:07:17 +0000
Message-ID: <586440.c6794174597@nixpkgs.nixlore.dev>
In-Reply-To: <586440@nixpkgs.nixlore.dev>
References: <586440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586440#issuecomment-6794174597
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111110717.1STuy75eMR7pJWiAaDPasvKlo5LLiuoPEVwNwnRpAo4@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586440`
Commit: [`46d24fd75a9d141dae746d635cef827086f36881`](https://github.com/NixOS/nixpkgs/commit/46d24fd75a9d141dae746d635cef827086f36881) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/46d24fd75a9d141dae746d635cef827086f36881..pull/586440/head))
Merge: [`7632a0c244ba4cf365cbcc51dd6db7e83d29d44f`](https://github.com/NixOS/nixpkgs/commit/7632a0c244ba4cf365cbcc51dd6db7e83d29d44f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43008688812/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l5wq99n2l2yprf6ndqf54dzfdp6c3vla-n8n-task-runner-launcher-1.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s1nvy5bnkp9fcjwj2jq429ac66wrlsbq-n8n-task-runner-launcher-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- n8n-task-runner-launcher

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- n8n-task-runner-launcher

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- n8n-task-runner-launcher
