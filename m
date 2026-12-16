From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zls_0_17: 0.17.0 -> 0.17.1
Date: Wed, 16 Dec 2026 14:28:05 +0000
Message-ID: <603211.c7774146402@nixpkgs.nixlore.dev>
In-Reply-To: <603211@nixpkgs.nixlore.dev>
References: <603211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603211#issuecomment-7774146402
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 603211 --tests`
Commit: [`33a79d9bf48ccc82040deeb621f9cd81657db8ca`](https://github.com/NixOS/nixpkgs/commit/33a79d9bf48ccc82040deeb621f9cd81657db8ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33a79d9bf48ccc82040deeb621f9cd81657db8ca..pull/603211/head))
Merge: [`fe88f74fc872c55c55536027ee6670a952f7e83c`](https://github.com/NixOS/nixpkgs/commit/fe88f74fc872c55c55536027ee6670a952f7e83c)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/49817501798/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v0h6qmjlzvd0pqg11nrp4dm2gq7g41nw-zls-0.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y9984nz27cyqn496ifzhxwnl23801blw-zls-0.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9jv2sk36139qpcbpdf8h1ad8lii6z9n8-zls-0.17.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- zls (zls_0_17)

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zls (zls_0_17)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- zls (zls_0_17)
