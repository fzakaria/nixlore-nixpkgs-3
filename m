From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.31.0 -> 0.32.0
Date: Mon, 28 Dec 2026 15:23:33 +0000
Message-ID: <608515.c8155047364@nixpkgs.nixlore.dev>
In-Reply-To: <608515@nixpkgs.nixlore.dev>
References: <608515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608515#issuecomment-8155047364
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a2da94d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a2da94da4de1338491f728635a0cbdd09f515f24))

Command: `nixpkgs-review pr 608515 --tests`
Commit: [`60705e4e7454464db2078d603d212ae3af0fdef1`](https://github.com/NixOS/nixpkgs/commit/60705e4e7454464db2078d603d212ae3af0fdef1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60705e4e7454464db2078d603d212ae3af0fdef1..pull/608515/head))
Merge: [`f43be3e027049171945370ce1b6e7d78a851a3c4`](https://github.com/NixOS/nixpkgs/commit/f43be3e027049171945370ce1b6e7d78a851a3c4)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/52319684333/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fvp7mki83yym0zl495x0bzkl2zrnf4fk-radicle-httpd-0.32.0
```
---
### `x86_64-linux`
:x: 2 packages failed to build:

- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`
:x: 1 package failed to build:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
