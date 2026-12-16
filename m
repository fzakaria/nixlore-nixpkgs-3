From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Wed, 16 Dec 2026 16:09:59 +0000
Message-ID: <584562.c7777404466@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7777404466
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216160959.xPG1cVU9QqXufUIuEkqKvQrgtKXMB-yGvQ3McAnjj5U@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 584562 --tests`
Commit: [`31248c8af4f97b62875ea0f546839e541018ab25`](https://github.com/NixOS/nixpkgs/commit/31248c8af4f97b62875ea0f546839e541018ab25) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31248c8af4f97b62875ea0f546839e541018ab25..pull/584562/head))
Merge: [`96d7d783ea7ad23d200239897c6ca057aace8b10`](https://github.com/NixOS/nixpkgs/commit/96d7d783ea7ad23d200239897c6ca057aace8b10)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/49822938609/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/2jsk2dl1sqcdvhs12fx88jkkpyx6ad8i-ladybird-2026.51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/i66kscy1fqjw6s3wxi75hlw60h4rk1z1-ladybird-2026.51.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/85piaswzqqmbbh4qpwwrwbixbjw4aj7a-ladybird-2026.51.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- ladybird.tests.nixosTest
:white_check_mark: 1 package built:

- ladybird

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ladybird
:grey_question: 1 package not supported on this runner:

- ladybird.tests.nixosTest

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ladybird
