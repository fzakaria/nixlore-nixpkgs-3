From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 2.0.3 -> 2.2.3
Date: Fri, 23 Oct 2026 14:32:50 +0000
Message-ID: <549363.c6367328782@nixpkgs.nixlore.dev>
In-Reply-To: <549363@nixpkgs.nixlore.dev>
References: <549363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549363#issuecomment-6367328782
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023143250.bkXoiumIxS-QGH6CBkFPgWz-_cH4qYcJ2l5nV17Qs_Y@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 549363`
Commit: [`3aedd971ea8ecc5c58d17c6156ab8c3a7154da4e`](https://github.com/NixOS/nixpkgs/commit/3aedd971ea8ecc5c58d17c6156ab8c3a7154da4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3aedd971ea8ecc5c58d17c6156ab8c3a7154da4e..pull/549363/head))
Merge: [`c11aa40326c6c66f589fc2bf712b942c8f7af7d6`](https://github.com/NixOS/nixpkgs/commit/c11aa40326c6c66f589fc2bf712b942c8f7af7d6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39966944289/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/926f2s3rq2qkvaykds8mipqghgsj2yl6-vault-2.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m1fs0qg0w7rpa83drf9qb3svdlvjkq7z-vault-2.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wy55v2kywmjli6pq29ihnp7c3iva8llf-vault-2.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vault

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vault

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vault
