From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dutctl: 1.0.0-alpha.4-unstable-2026-09-29 -> 1.0.0-beta.2-unstable-2026-12-14
Date: Fri, 23 Oct 2026 04:26:13 +0000
Message-ID: <572778.c6357362771@nixpkgs.nixlore.dev>
In-Reply-To: <572778@nixpkgs.nixlore.dev>
References: <572778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572778#issuecomment-6357362771
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261023042613.w8nNP7zcki8QI8IFicP8tmAhEn626s_LhSIGV5uEen8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 572778`
Commit: [`3203e59e9f0f7ac2612bc2bd50d107f92222e117`](https://github.com/NixOS/nixpkgs/commit/3203e59e9f0f7ac2612bc2bd50d107f92222e117) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3203e59e9f0f7ac2612bc2bd50d107f92222e117..pull/572778/head))
Merge: [`2cd6793283a3f4fb90c92768f1409bc119189642`](https://github.com/NixOS/nixpkgs/commit/2cd6793283a3f4fb90c92768f1409bc119189642)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39899596317/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/931p84dvnwvw5m08rlrqlj0j6bqf5ph4-dutctl-1.0.0-alpha.5-unstable-2026-10-15
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gh9cb1d2kq8ms7d89kaf2dsa5n0cq66-dutctl-1.0.0-alpha.5-unstable-2026-10-15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7lmcrb70rcgd1kgk07w0si2bgd7k0yf0-dutctl-1.0.0-alpha.5-unstable-2026-10-15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dutctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dutctl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dutctl
