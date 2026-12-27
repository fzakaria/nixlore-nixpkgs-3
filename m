From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfish: patch package name in setup.py; jello-lang: skip python metadata check
Date: Sun, 27 Dec 2026 14:03:33 +0000
Message-ID: <608060.c8122138472@nixpkgs.nixlore.dev>
In-Reply-To: <608060@nixpkgs.nixlore.dev>
References: <608060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608060#issuecomment-8122138472
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608060 --tests`
Commit: [`b62efa69ae44a7be429096f234feccfb088f5510`](https://github.com/NixOS/nixpkgs/commit/b62efa69ae44a7be429096f234feccfb088f5510) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b62efa69ae44a7be429096f234feccfb088f5510..pull/608060/head))
Merge: [`56cb8f69f1a814fc69664bb7f946f5cba8ba83ae`](https://github.com/NixOS/nixpkgs/commit/56cb8f69f1a814fc69664bb7f946f5cba8ba83ae)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52119148987/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h3h9ldpkj91dv89llb3day61af4r2z51-jellyfish-0-unstable-2024-05-27 \
  /nix/store/yry65l3fx1srw1biwr1r7k1q5f7cdl3p-jello-lang-0-unstable-2025-01-07-dist \
  /nix/store/r0ab6jj8bp02c7a600dcfy6y50144lbn-jello-lang-0-unstable-2025-01-07 \
  /nix/store/vksln8rakbxjfdq2jakb67xc27yqy80n-jellyfish-0-unstable-2024-05-27-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q5ds1w0s6jn7k9n2kh8r73xlmd39wa0d-jellyfish-0-unstable-2024-05-27-dist \
  /nix/store/jrfrh7d8rxcy43gr4mdrvzilgk0kwza3-jello-lang-0-unstable-2025-01-07-dist \
  /nix/store/lq7z2mvqq93mmnslkwxsfyc138s1jj69-jellyfish-0-unstable-2024-05-27 \
  /nix/store/gf4cp8ax7k9rlqp4x281jfqvwxfsbwbw-jello-lang-0-unstable-2025-01-07
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vg4j33ccdh2sr261r5gds75yf923gqxn-jello-lang-0-unstable-2025-01-07 \
  /nix/store/cfkqwr83mxg418acdk4g9d0c125iz82y-jello-lang-0-unstable-2025-01-07-dist \
  /nix/store/r2vff01cv10a9sm3a4084m9nzhfw86f4-jellyfish-0-unstable-2024-05-27-dist \
  /nix/store/mm3xvx8dgyir9sfpqzjdwviyp4j01ah7-jellyfish-0-unstable-2024-05-27
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- jellyfish
- jello-lang

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- jellyfish
- jello-lang

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- jello-lang
- jellyfish
