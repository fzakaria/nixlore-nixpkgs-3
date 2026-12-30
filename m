From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swiftPackages.swift-build: fix code signing on Darwin
Date: Wed, 30 Dec 2026 09:18:57 +0000
Message-ID: <609337.c8216218723@nixpkgs.nixlore.dev>
In-Reply-To: <609337@nixpkgs.nixlore.dev>
References: <609337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609337#issuecomment-8216218723
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 609337 --tests -p swiftPackages.swift-build -p swiftpm`
Commit: [`29ef6ecd526c4c91fc9ee81ba89912552af448d0`](https://github.com/NixOS/nixpkgs/commit/29ef6ecd526c4c91fc9ee81ba89912552af448d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/29ef6ecd526c4c91fc9ee81ba89912552af448d0..pull/609337/head))
Merge: [`515afc8967eb94514f580a316aed61a38c7d7305`](https://github.com/NixOS/nixpkgs/commit/515afc8967eb94514f580a316aed61a38c7d7305)

Triggered by @kinnrai (72676584)
Logs: https://github.com/kinnrai/nixpkgs-review-gha/actions/runs/52717602357/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.swift-testing
:white_check_mark: 2 packages built:

- swiftPackages.swift-build
- swiftpm

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.swift-testing
:white_check_mark: 2 packages built:

- swiftPackages.swift-build
- swiftpm

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.swift-testing
:white_check_mark: 2 packages built:

- swiftPackages.swift-build
- swiftpm
