From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevela: 1.11.1 -> 1.12.0
Date: Sat, 28 Nov 2026 12:28:15 +0000
Message-ID: <594530.c7239248969@nixpkgs.nixlore.dev>
In-Reply-To: <594530@nixpkgs.nixlore.dev>
References: <594530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594530#issuecomment-7239248969
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128122815.xYhO1EOpz5AfeAatYehsL7d6dmEJdALvnhPlDlTX-9c@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594530`
Commit: [`707b914175134a53e48b00b93733a5284e4e1bea`](https://github.com/NixOS/nixpkgs/commit/707b914175134a53e48b00b93733a5284e4e1bea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/707b914175134a53e48b00b93733a5284e4e1bea..pull/594530/head))
Merge: [`0efa23e18177acfd7bf3eb08cbbcabece36396e9`](https://github.com/NixOS/nixpkgs/commit/0efa23e18177acfd7bf3eb08cbbcabece36396e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46143628219/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r23phldild255rxc78k5v2d7vamfn69-kubevela-1.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vj4yay753a49lh0hz6m62kw107kwmnfd-kubevela-1.11.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q8spxvprfmy7r0f09g6rlm7164invxr8-kubevela-1.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubevela

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubevela

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubevela
