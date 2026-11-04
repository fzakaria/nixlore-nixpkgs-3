From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shaarli: 0.16.7 -> 0.17.0
Date: Wed, 04 Nov 2026 08:13:30 +0000
Message-ID: <572445.c6625994111@nixpkgs.nixlore.dev>
In-Reply-To: <572445@nixpkgs.nixlore.dev>
References: <572445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572445#issuecomment-6625994111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104081330.UVC4GLCtaUqKR0tYfOQb2JvMxBCuABgvGdzRJ886xH0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 572445`
Commit: [`4216d206aba25d95347a49ab4fc8cd4868eeb9fe`](https://github.com/NixOS/nixpkgs/commit/4216d206aba25d95347a49ab4fc8cd4868eeb9fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4216d206aba25d95347a49ab4fc8cd4868eeb9fe..pull/572445/head))
Merge: [`5036a40df737b2fcfd1576f16944fc98dbed9592`](https://github.com/NixOS/nixpkgs/commit/5036a40df737b2fcfd1576f16944fc98dbed9592)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797334027/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fjdwdc52db1f1w3wn25d9qkr7yffpm6v-shaarli-0.16.10-doc \
  /nix/store/8cg905vansiisk4v57fn56yd27kbz581-shaarli-0.16.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0zkxqng51vlza302xjcjcbvaz9px4jk-shaarli-0.16.10-doc \
  /nix/store/289c795p191b18yxn1yijaladbmnrfsx-shaarli-0.16.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9gd3lr0j375mxg4q4pj1y2nqzivnwzm0-shaarli-0.16.10-doc \
  /nix/store/7pf7sbjj39cbbk8lyrbq0rziwryclbid-shaarli-0.16.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shaarli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shaarli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shaarli
