From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] olivetin-3k: 3000.24.1 -> 3000.24.3
Date: Sun, 27 Dec 2026 16:21:31 +0000
Message-ID: <608115.c8124877338@nixpkgs.nixlore.dev>
In-Reply-To: <608115@nixpkgs.nixlore.dev>
References: <608115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608115#issuecomment-8124877338
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608115 --tests`
Commit: [`b8fd71eeaf03e8125847450cdfe0ada7ae005d4c`](https://github.com/NixOS/nixpkgs/commit/b8fd71eeaf03e8125847450cdfe0ada7ae005d4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8fd71eeaf03e8125847450cdfe0ada7ae005d4c..pull/608115/head))
Merge: [`569390c46d5ebbe8e0696d4a957cce034cf1da5e`](https://github.com/NixOS/nixpkgs/commit/569390c46d5ebbe8e0696d4a957cce034cf1da5e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52135702467/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9drgbzpihb8hi291x94gsdw4skxq8yhd-vm-test-run-olivetin \
  /nix/store/4vd7rhds26cf3g323km6chbid0g0njj9-olivetin-3000.24.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v3k3b4lhjqnnblidbwl0r8sqq521lm30-olivetin-3000.24.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bpanilhxg8a1gg4xmgak47pnlxa3x3lc-olivetin-3000.24.3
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
