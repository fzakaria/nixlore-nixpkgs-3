From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spring-boot-cli: 4.1.1 -> 4.2.1
Date: Fri, 30 Oct 2026 07:16:19 +0000
Message-ID: <580143.c6517191145@nixpkgs.nixlore.dev>
In-Reply-To: <580143@nixpkgs.nixlore.dev>
References: <580143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580143#issuecomment-6517191145
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030071619.4R3nkiDMpRk3YgKRfx0jRHleGa7UwHW-joQhBbfu9rE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580143`
Commit: [`a5c54e3cef502f77f9eee76b477154f9a652a43b`](https://github.com/NixOS/nixpkgs/commit/a5c54e3cef502f77f9eee76b477154f9a652a43b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5c54e3cef502f77f9eee76b477154f9a652a43b..pull/580143/head))
Merge: [`a29bd8d190b7a7cbd79fc363c0e714977720926e`](https://github.com/NixOS/nixpkgs/commit/a29bd8d190b7a7cbd79fc363c0e714977720926e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41018600498/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2fq2krjh7yfqn3932c08d1jfj25k3v0k-spring-boot-cli-4.1.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bz3984y0ihvh45f3alsimpp4kwj67x9k-spring-boot-cli-4.1.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xwc8823aflz3w1fw8ny9pmahr8r3k25-spring-boot-cli-4.1.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- spring-boot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- spring-boot-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- spring-boot-cli
