From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inngest: 1.45.1 -> 1.60.0
Date: Mon, 19 Oct 2026 22:56:44 +0000
Message-ID: <575488.c6279172206@nixpkgs.nixlore.dev>
In-Reply-To: <575488@nixpkgs.nixlore.dev>
References: <575488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575488#issuecomment-6279172206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019225644.0zWb3SeWStL0eN5kW1w9Hn8XVOGpc0Eowq_HBiboJ6I@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575488`
Commit: [`af32e63b23922727e4d565a10df881501aef7793`](https://github.com/NixOS/nixpkgs/commit/af32e63b23922727e4d565a10df881501aef7793) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af32e63b23922727e4d565a10df881501aef7793..pull/575488/head))
Merge: [`0d1b96b0618c6044de860165041c401c7280e164`](https://github.com/NixOS/nixpkgs/commit/0d1b96b0618c6044de860165041c401c7280e164)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39336159757/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9kvrslk90429n2yfha85g3ys7wpd4p2-inngest-1.46.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjn1ygzrsmjvkkm2mnmwxvrdjz9ikkih-inngest-1.46.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- inngest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- inngest

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- inngest
