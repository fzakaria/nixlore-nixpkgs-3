From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluxcd-operator-mcp: 0.58.1 -> 0.65.0
Date: Thu, 12 Nov 2026 18:53:49 +0000
Message-ID: <586956.c6832933578@nixpkgs.nixlore.dev>
In-Reply-To: <586956@nixpkgs.nixlore.dev>
References: <586956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586956#issuecomment-6832933578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112185349.fWoe_j6kBuyyEMzhBIyKlOV53DCnFjf5DCgqHLD4uCA@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586956`
Commit: [`2f1b891845de3105c78fa17f89212d8b35249da6`](https://github.com/NixOS/nixpkgs/commit/2f1b891845de3105c78fa17f89212d8b35249da6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f1b891845de3105c78fa17f89212d8b35249da6..pull/586956/head))
Merge: [`5fe1b5b625da4a5d0e2b90abd288ba2f17962341`](https://github.com/NixOS/nixpkgs/commit/5fe1b5b625da4a5d0e2b90abd288ba2f17962341)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43272886215/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hafz9bgwcv4vx9iimkjxjka67ylyy1j0-fluxcd-operator-mcp-0.62.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z2lb73zcf2al8lkl3ckwgq15h1kqwdhw-fluxcd-operator-mcp-0.62.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluxcd-operator-mcp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fluxcd-operator-mcp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fluxcd-operator-mcp
