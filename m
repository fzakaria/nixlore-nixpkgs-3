From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bilibili: 1.20.0-2 -> 1.21.2-1
Date: Sun, 29 Nov 2026 23:50:39 +0000
Message-ID: <595198.c7264768573@nixpkgs.nixlore.dev>
In-Reply-To: <595198@nixpkgs.nixlore.dev>
References: <595198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595198#issuecomment-7264768573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129235039.CKCu0wPQ9hPkRRaU_x1xCG0DGOb4L_-rRGIKq0orSfc@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595198`
Commit: [`e79ff6fd17dbf7e847f3c317e39583b7160f1b19`](https://github.com/NixOS/nixpkgs/commit/e79ff6fd17dbf7e847f3c317e39583b7160f1b19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e79ff6fd17dbf7e847f3c317e39583b7160f1b19..pull/595198/head))
Merge: [`a685c8299dfa2b472e6914775993a6f2fde6e578`](https://github.com/NixOS/nixpkgs/commit/a685c8299dfa2b472e6914775993a6f2fde6e578)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46325254451/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mfh2k1vspgr9lyxi1qfx954q0i6sy3m6-bilibili-1.21.0-1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wv2hf76vffm3n8l6kqi8459n243nbslq-bilibili-1.21.0-1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bilibili

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bilibili
