From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 3.1.1 -> 3.2.0
Date: Mon, 14 Dec 2026 15:46:47 +0000
Message-ID: <602164.c7704753387@nixpkgs.nixlore.dev>
In-Reply-To: <602164@nixpkgs.nixlore.dev>
References: <602164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602164#issuecomment-7704753387
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 602164 --tests`
Commit: [`65df2ad9c93923d16dbc3d0fec272e43487f91f4`](https://github.com/NixOS/nixpkgs/commit/65df2ad9c93923d16dbc3d0fec272e43487f91f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65df2ad9c93923d16dbc3d0fec272e43487f91f4..pull/602164/head))
Merge: [`870fdb70201b9ca71a8b24dd8976f5e5d27b43d0`](https://github.com/NixOS/nixpkgs/commit/870fdb70201b9ca71a8b24dd8976f5e5d27b43d0)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/49323590240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x871inkf6jyrc26f32sxh0qsbaji4kdb-dua-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lw87z11l8mkpgr7kbar8wnc689inja1y-dua-3.2.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cq3m3i2k8w6dljfg2zjqbh68flrqaydr-dua-3.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dua
