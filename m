From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Mon, 07 Dec 2026 11:56:47 +0000
Message-ID: <584562.c7481253028@nixpkgs.nixlore.dev>
In-Reply-To: <584562@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#issuecomment-7481253028
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207115647.VU7DLeUXm_wq1-yehD1s0QyAiv_cAIe8Vb_KGCyzqsY@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 584562`
Commit: [`7a167c0341abd2c404f0fe0edc5f62fe00ff6eec`](https://github.com/NixOS/nixpkgs/commit/7a167c0341abd2c404f0fe0edc5f62fe00ff6eec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a167c0341abd2c404f0fe0edc5f62fe00ff6eec..pull/584562/head))
Merge: [`88e6abaa08d9b56f333fbed62fc0cb8f79cf36b6`](https://github.com/NixOS/nixpkgs/commit/88e6abaa08d9b56f333fbed62fc0cb8f79cf36b6)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/47804544990/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/v8szi4rg0qqb3dnhdwrglxpzrb1rp3cc-ladybird-2026.49.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/2iva5987fg5i0nrd24iawwm7j5z8mydb-ladybird-2026.49.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ladybird

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ladybird

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- ladybird
