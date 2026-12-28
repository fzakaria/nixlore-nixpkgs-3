From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.11] radicle-explorer: 0-unstable-2026-11-23 -> 0-unstable-2026-12-24; radicle-httpd: 0.31.0 -> 0.32.0
Date: Mon, 28 Dec 2026 16:42:08 +0000
Message-ID: <608559.c8157259048@nixpkgs.nixlore.dev>
In-Reply-To: <608559@nixpkgs.nixlore.dev>
References: <608559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608559#issuecomment-8157259048
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608559 --tests`
Commit: [`fc3f46323e5deb737003326a4352452b289fe419`](https://github.com/NixOS/nixpkgs/commit/fc3f46323e5deb737003326a4352452b289fe419) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc3f46323e5deb737003326a4352452b289fe419..pull/608559/head))
Merge: [`e6ab2a7226953e2b00d73181084716f491582caf`](https://github.com/NixOS/nixpkgs/commit/e6ab2a7226953e2b00d73181084716f491582caf)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52337009617/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/chnbbyh9ysijbmq539h9ab2142rli8yh-radicle-httpd-0.32.0 \
  /nix/store/jc83kbxj24d1wyzjs9ki3zmn2330nkf8-vm-test-run-radicle \
  /nix/store/bcr1zn6k5l30fr396kih1lqki4gldv06-radicle-explorer-0-unstable-2026-12-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gs414wlmncf5jd9cc0d5pyq5f815vgmi-radicle-httpd-0.32.0 \
  /nix/store/476v2b6ydvz2bp0lg2axxsmckcsjg7aq-radicle-explorer-0-unstable-2026-12-24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6q26bbbfz7kmdg09fz86dc6v25bynk5x-radicle-explorer-0-unstable-2026-12-24 \
  /nix/store/hc0wmk16hkambj9m98a9kr05524nfx14-radicle-httpd-0.32.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
