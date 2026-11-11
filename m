From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-azuretools.vscode-bicep: 0.48.1 -> 0.50.24
Date: Wed, 11 Nov 2026 12:00:04 +0000
Message-ID: <586105.c6795217388@nixpkgs.nixlore.dev>
In-Reply-To: <586105@nixpkgs.nixlore.dev>
References: <586105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586105#issuecomment-6795217388
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111120004.a2oCgHSG-yZN8o9PrmjDzTtxlah3BBI5c-345AELJZs@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586105`
Commit: [`4fc852feeb3d107a12f67429a1e60ca68b054026`](https://github.com/NixOS/nixpkgs/commit/4fc852feeb3d107a12f67429a1e60ca68b054026) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4fc852feeb3d107a12f67429a1e60ca68b054026..pull/586105/head))
Merge: [`3889370fc356057a54794a0a6c0c9daf8e388050`](https://github.com/NixOS/nixpkgs/commit/3889370fc356057a54794a0a6c0c9daf8e388050)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43015826851/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyfrpqpyvwi77nyfnhsx4pd12fswh6xl-vscode-extension-ms-azuretools-vscode-bicep-0.49.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- vscode-extensions.ms-azuretools.vscode-bicep
