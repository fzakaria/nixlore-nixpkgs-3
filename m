From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova: 3.12.3 -> 3.12.5
Date: Thu, 26 Nov 2026 01:54:33 +0000
Message-ID: <593254.c7180268049@nixpkgs.nixlore.dev>
In-Reply-To: <593254@nixpkgs.nixlore.dev>
References: <593254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593254#issuecomment-7180268049
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126015433.klr6A3dMCD8nRrF68J2TbMarqSAKQpSuK4tLtcxkHfs@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593254`
Commit: [`8ac4b4988195b413cfa864ecab1771c9b8af0301`](https://github.com/NixOS/nixpkgs/commit/8ac4b4988195b413cfa864ecab1771c9b8af0301) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ac4b4988195b413cfa864ecab1771c9b8af0301..pull/593254/head))
Merge: [`99b10af4a12c5e6bd6b14ac159fad3c4a9f3a02d`](https://github.com/NixOS/nixpkgs/commit/99b10af4a12c5e6bd6b14ac159fad3c4a9f3a02d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737893073/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2lj9zas2115d7vqmm8rlmcj9l3nz9gma-nova-3.12.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vx0wimv5r35ai6gsblsvz78vyhj8n5i6-nova-3.12.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ai692j3nhyj3860n88v31ag17zzg1p6h-nova-3.12.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nova

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nova

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nova
