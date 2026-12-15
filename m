From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] olivetin-3k: 3000.24.0 -> 3000.24.1
Date: Tue, 15 Dec 2026 18:09:56 +0000
Message-ID: <602852.c7744979763@nixpkgs.nixlore.dev>
In-Reply-To: <602852@nixpkgs.nixlore.dev>
References: <602852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602852#issuecomment-7744979763
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 602852 --tests`
Commit: [`36dca94c0edb65af0d0148974d74c03fbbbd7a36`](https://github.com/NixOS/nixpkgs/commit/36dca94c0edb65af0d0148974d74c03fbbbd7a36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36dca94c0edb65af0d0148974d74c03fbbbd7a36..pull/602852/head))
Merge: [`fe3c6223723e61119ddcce8d1e90e255d6386221`](https://github.com/NixOS/nixpkgs/commit/fe3c6223723e61119ddcce8d1e90e255d6386221)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/49609589748/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qnqg57482ik9z9sxmdzbz0wnvxza38bc-olivetin-3000.24.1 \
  /nix/store/vnh4949aj56sbb5dawgngazf9m30l1d3-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n351jjccrj8c5znmhpbnjkf00na3xxmr-olivetin-3000.24.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fs3smp4ncccjg91lh7g8fc2jfkfjgkay-olivetin-3000.24.1
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- olivetin-3k.tests.olivetin
:white_check_mark: 1 package built:

- olivetin-3k

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin
