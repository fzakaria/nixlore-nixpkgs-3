From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typos-lsp: 0.1.56 -> 0.1.59
Date: Thu, 22 Oct 2026 05:24:52 +0000
Message-ID: <573160.c6333436816@nixpkgs.nixlore.dev>
In-Reply-To: <573160@nixpkgs.nixlore.dev>
References: <573160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573160#issuecomment-6333436816
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022052452.Z0eZU5RuuOkf3DPTRXov34rrx2YK3kRti3960gr3Eog@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573160`
Commit: [`606a98237e4b490591b940126318244242b2c318`](https://github.com/NixOS/nixpkgs/commit/606a98237e4b490591b940126318244242b2c318) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/606a98237e4b490591b940126318244242b2c318..pull/573160/head))
Merge: [`483b606c11da98a93535dc9b62089a5279724415`](https://github.com/NixOS/nixpkgs/commit/483b606c11da98a93535dc9b62089a5279724415)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39436795361/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9090zbaxfjfvqv034mbpshglcxz2nnd-vscode-extension-tekumara-typos-vscode-0.1.56 \
  /nix/store/14yfzzlj0k9xkdwv0g4ymsysnkb71vxq-typos-lsp-0.1.57
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ai3p4m3ywm9sq48c1an3yqp9xsj2m1xf-vscode-extension-tekumara-typos-vscode-0.1.56 \
  /nix/store/0zg24gpypzmvwm8g01kpa51rblw55x2j-typos-lsp-0.1.57
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6w090r8rhrn48sr0fksiaarhbhj8sry4-typos-lsp-0.1.57 \
  /nix/store/sj4dbkvi96cplgyk6vd8j00n3bhcjc97-vscode-extension-tekumara-typos-vscode-0.1.56
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- typos-lsp
- vscode-extensions.tekumara.typos-vscode

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- typos-lsp
- vscode-extensions.tekumara.typos-vscode

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- typos-lsp
- vscode-extensions.tekumara.typos-vscode
