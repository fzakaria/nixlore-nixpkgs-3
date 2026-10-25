From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-hostname: 0-unstable-2026-05-12 -> 0-unstable-2026-12-09
Date: Sun, 25 Oct 2026 14:39:14 +0000
Message-ID: <522717.c6398992305@nixpkgs.nixlore.dev>
In-Reply-To: <522717@nixpkgs.nixlore.dev>
References: <522717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522717#issuecomment-6398992305
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261025143914.LU1jtCiAAhU-IYP9iuwwNNGeorXK8y8lYjVSSEhawMA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 522717`
Commit: [`41372176bcc28b968cb9f4662fa1c867488a103a`](https://github.com/NixOS/nixpkgs/commit/41372176bcc28b968cb9f4662fa1c867488a103a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41372176bcc28b968cb9f4662fa1c867488a103a..pull/522717/head))
Merge: [`123b50e8e3e37ffda73b5bf7d736bf8e04473bcf`](https://github.com/NixOS/nixpkgs/commit/123b50e8e3e37ffda73b5bf7d736bf8e04473bcf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40202850838/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ahmqw3h8jmsck4ygwa7rsbh8hylh2gla-uutils-hostname-0-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3925ns2czr2bkd7j3097gsp4zvf5b195-uutils-hostname-0-unstable-2026-10-17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nznkgpmfqq0w3p60fl4jz0srqcv3h9s-uutils-hostname-0-unstable-2026-10-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-hostname

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- uutils-hostname
