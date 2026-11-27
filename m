From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-mongodb-exporter: 0.54.0 -> 0.56.0
Date: Fri, 27 Nov 2026 10:28:38 +0000
Message-ID: <593986.c7215930085@nixpkgs.nixlore.dev>
In-Reply-To: <593986@nixpkgs.nixlore.dev>
References: <593986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593986#issuecomment-7215930085
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127102838.mRSJsuygdudu44AcGYLsJ2fCBzomPJs28neF5BA7hAY@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593986`
Commit: [`94d7b7bc8c483c4a888f8d188f5e99e96963f957`](https://github.com/NixOS/nixpkgs/commit/94d7b7bc8c483c4a888f8d188f5e99e96963f957) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94d7b7bc8c483c4a888f8d188f5e99e96963f957..pull/593986/head))
Merge: [`49210df270e80e5be11b00750c0448282f2c93bf`](https://github.com/NixOS/nixpkgs/commit/49210df270e80e5be11b00750c0448282f2c93bf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45981113981/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ihrfdrfw86x01q9cmy198vll0sjaawhq-mongodb_exporter-0.55.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qw0djvr9hg9cnn0dbyyc1nmsi741rqav-mongodb_exporter-0.55.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6ps22j6rkxm8rzgilp179g93x63gl6h-mongodb_exporter-0.55.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-mongodb-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-mongodb-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-mongodb-exporter
