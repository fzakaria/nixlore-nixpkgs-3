From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dux-icons: init at 2.2.0
Date: Sat, 19 Dec 2026 10:09:22 +0000
Message-ID: <604590.c7865157300@nixpkgs.nixlore.dev>
In-Reply-To: <604590@nixpkgs.nixlore.dev>
References: <604590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604590#issuecomment-7865157300
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`248a013`](https://github.com/Defelo/nixpkgs-review-gha/commit/248a013a1e60cb18f6897786390361906cec2404))

Command: `nixpkgs-review pr 604590`
Commit: [`e65f7e5abf92a1395a7ecf317ff48d814ff2e835`](https://github.com/NixOS/nixpkgs/commit/e65f7e5abf92a1395a7ecf317ff48d814ff2e835) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e65f7e5abf92a1395a7ecf317ff48d814ff2e835..pull/604590/head))
Merge: [`c6c845ee6c5a5e788e1be8b53fc38b16e8d554c7`](https://github.com/NixOS/nixpkgs/commit/c6c845ee6c5a5e788e1be8b53fc38b16e8d554c7)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/50473947269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/avwrn5wms2bgpfd95kkxjakd7823b6mg-dux-icons-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/4qcmaysd9827c8cqmf9mrpii44jg4hh3-dux-icons-2.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dux-icons

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dux-icons
