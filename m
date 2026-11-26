From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matomo: 5.14.2 -> 6.0.1
Date: Thu, 26 Nov 2026 01:58:44 +0000
Message-ID: <593211.c7180337501@nixpkgs.nixlore.dev>
In-Reply-To: <593211@nixpkgs.nixlore.dev>
References: <593211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593211#issuecomment-7180337501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126015844.Fcm1CjFS2acy6XQUREj3SyoflVu1HBdrIjuS6MEwmvA@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593211`
Commit: [`4e04ed924a7dd015ce032296dbbf60ef832bc215`](https://github.com/NixOS/nixpkgs/commit/4e04ed924a7dd015ce032296dbbf60ef832bc215) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e04ed924a7dd015ce032296dbbf60ef832bc215..pull/593211/head))
Merge: [`3d12af5b31de541fce3eabef7150a91617dafff4`](https://github.com/NixOS/nixpkgs/commit/3d12af5b31de541fce3eabef7150a91617dafff4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738589619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0p1ydlsp3vifyl9br0cqxjybn8x5rw1-matomo-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h0ps2nqn960phgazp4fa28jxbhdhvnn7-matomo-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pqih0ixckf9w76v4mv0kqa72rrbk4qrc-matomo-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- matomo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- matomo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- matomo
