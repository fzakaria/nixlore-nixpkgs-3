From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-poi: 0.18.6 -> 0.18.8
Date: Tue, 24 Nov 2026 22:11:19 +0000
Message-ID: <592423.c7145916706@nixpkgs.nixlore.dev>
In-Reply-To: <592423@nixpkgs.nixlore.dev>
References: <592423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592423#issuecomment-7145916706
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124221119.JcpPZRKDlkBiaCMNIORDeclX6cKrrQITzI3BJ12w1o0@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592423`
Commit: [`4d34d4cd327c9ede0786efc80a1824ad9852c721`](https://github.com/NixOS/nixpkgs/commit/4d34d4cd327c9ede0786efc80a1824ad9852c721) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d34d4cd327c9ede0786efc80a1824ad9852c721..pull/592423/head))
Merge: [`5846f415deb8ea2393244162b5f8833301c9968e`](https://github.com/NixOS/nixpkgs/commit/5846f415deb8ea2393244162b5f8833301c9968e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45496696804/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7iy23s9nj2q9qjhffp0y7dr7sn976dn-gh-poi-0.18.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yw2ny3i58g6hgwvq4xn0af30j05kjdy4-gh-poi-0.18.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g82vq9v3jds0kpb1s0gls0biqgacj2vq-gh-poi-0.18.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gh-poi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gh-poi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gh-poi
