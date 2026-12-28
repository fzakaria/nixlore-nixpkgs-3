From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: add libstdc++ for Minecraft 26.1
Date: Mon, 28 Dec 2026 09:49:09 +0000
Message-ID: <608377.c8146286393@nixpkgs.nixlore.dev>
In-Reply-To: <608377@nixpkgs.nixlore.dev>
References: <608377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608377#issuecomment-8146286393
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608377`
Commit: [`915206d1c5b2eb6ad95dee8671c9a7c26a0e6193`](https://github.com/NixOS/nixpkgs/commit/915206d1c5b2eb6ad95dee8671c9a7c26a0e6193) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/915206d1c5b2eb6ad95dee8671c9a7c26a0e6193..pull/608377/head))
Merge: [`505897fe4cecb2db111ab08af2de4c4bfd0d4cae`](https://github.com/NixOS/nixpkgs/commit/505897fe4cecb2db111ab08af2de4c4bfd0d4cae)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/52269178143/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/bxah9dqcbpf8bi758g22pfd3gjw666hn-hmcl-3.17.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/661jbgdyy9ma9damwkgkvlswwfqqcqm3-hmcl-3.17.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- hmcl
