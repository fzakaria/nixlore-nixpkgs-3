From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] bun: build from source
Date: Tue, 08 Dec 2026 10:36:27 +0000
Message-ID: <555390.c7514224595@nixpkgs.nixlore.dev>
In-Reply-To: <555390@nixpkgs.nixlore.dev>
References: <555390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555390#issuecomment-7514224595
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208103627.B8MJU_Lek-UjmElxkxeTJzFXFnWOC7AfPAF5Xppq0h8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c55fde5`](https://github.com/Defelo/nixpkgs-review-gha/commit/c55fde50bfddab36ea854e7685311a865aeffbd0))

Command: `nixpkgs-review pr 555390 --tests -p bun --build-args='--max-jobs 1 --cores 3 --option extra-substituters "https://nix-community.cachix.org https://cache.numtide.com?priority=41" --option extra-trusted-public-keys "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs= niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="'`
Commit: [`45bf6775119c19ec1a9f83487730fda492a2eb0c`](https://github.com/NixOS/nixpkgs/commit/45bf6775119c19ec1a9f83487730fda492a2eb0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45bf6775119c19ec1a9f83487730fda492a2eb0c..pull/555390/head))
Merge: [`19b1a9cddeb934cba47d192b28edf1c806440e44`](https://github.com/NixOS/nixpkgs/commit/19b1a9cddeb934cba47d192b28edf1c806440e44)

Triggered by @9bingyin (37502927)
Logs: https://github.com/9bingyin/nixpkgs-review-gha/actions/runs/48032293740/attempts/1

---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- bun.tests.rust-unit
- bun.tests.offline-runtime
:white_check_mark: 1 package built:

- bun

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- bun.tests.rust-unit
- bun.tests.offline-runtime
:white_check_mark: 1 package built:

- bun

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 2 tests built:

- bun.tests.offline-runtime
- bun.tests.rust-unit
:white_check_mark: 1 package built:

- bun
