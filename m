From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghost-cli: 1.32.2 -> 1.35.1
Date: Mon, 02 Nov 2026 10:08:30 +0000
Message-ID: <560981.c6574456753@nixpkgs.nixlore.dev>
In-Reply-To: <560981@nixpkgs.nixlore.dev>
References: <560981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560981#issuecomment-6574456753
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102100830.v6Xmxt5nZMiLkxRt_KSIhMY9nGLRCYpA_y6pfm0FDmw@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 560981`
Commit: [`3cb0ab9958a08fde0e92983149c59ce54b67ac9b`](https://github.com/NixOS/nixpkgs/commit/3cb0ab9958a08fde0e92983149c59ce54b67ac9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cb0ab9958a08fde0e92983149c59ce54b67ac9b..pull/560981/head))
Merge: [`efaefee9db289b9f566e432a73de81a7d4fdfd51`](https://github.com/NixOS/nixpkgs/commit/efaefee9db289b9f566e432a73de81a7d4fdfd51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41424744522/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s8l33p3a3l41wp4034913wwk6qb5ifjg-ghost-cli-1.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z609g4250m6c8znwzra13dziddz6601y-ghost-cli-1.34.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghost-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghost-cli

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghost-cli
