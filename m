From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_14: fix build on Darwin with Clang 23
Date: Thu, 31 Dec 2026 15:42:26 +0000
Message-ID: <608823.c8258523081@nixpkgs.nixlore.dev>
In-Reply-To: <608823@nixpkgs.nixlore.dev>
References: <608823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608823#issuecomment-8258523081
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608823 --tests`
Commit: [`3e2804ef9b66b5afedaa6d4a270f0bc580832eee`](https://github.com/NixOS/nixpkgs/commit/3e2804ef9b66b5afedaa6d4a270f0bc580832eee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e2804ef9b66b5afedaa6d4a270f0bc580832eee..pull/608823/head))
Merge: [`75db96ab8cc685784db63518cc93673ece382be8`](https://github.com/NixOS/nixpkgs/commit/75db96ab8cc685784db63518cc93673ece382be8)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/52936214382/attempts/8

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/g0x692yzjq489q4zll8dc6rji79kkh10-outfieldr-1.1.1 \
  /nix/store/b5vd28pdyl0fn1gcqxr3xa71z6q4mlwp-zls-salted-138r89yaqv2j-0.14.0-zig-deps \
  /nix/store/5flf5iz8kfn4v5l1x1nx47z2w7r5sba9-zls-0.14.0 \
  /nix/store/yikwzy67j9m97nkpkhxa38gjjdg4i5bl-zig-0.14.1 \
  /nix/store/9hnkwsizl4ynhl6cjz9j2ilgz6755rvn-glsl_analyzer-1.7.1 \
  /nix/store/fk3adchhw2vfxr3r11r590n9hxlxrv1b-dt-1.3.1-unstable-2025-06-20 \
  /nix/store/a0acibndzdpc5nm4ivd631h5mb3j5mfz-bork-0.4.0-unstable-2025-04-18 \
  /nix/store/cl1bqi7vky4z3fs5xn49p1qvvdzwkjkl-zig-0.14.1-doc
```
---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- bork
- dt
- glsl_analyzer
- outfieldr
- tests.zig.fetchDeps.zig_0_14
- zig_0_14
- zls_0_14
