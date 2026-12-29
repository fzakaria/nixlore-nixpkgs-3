From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swiftpmHook: pass framework search paths to the linker
Date: Tue, 29 Dec 2026 15:58:48 +0000
Message-ID: <608940.c8191381632@nixpkgs.nixlore.dev>
In-Reply-To: <608940@nixpkgs.nixlore.dev>
References: <608940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608940#issuecomment-8191381632
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608940 --tests -p swiftpm -p swiftPackages.swiftpmHook -p swiftformat -p needle -p xcodegen -p dockutil -p autokbisw -p xtool`
Commit: [`f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9`](https://github.com/NixOS/nixpkgs/commit/f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9..pull/608940/head))
Merge: [`ca2b64f7484f0f9f3f7ff0d45a9fcbcccbaf1e39`](https://github.com/NixOS/nixpkgs/commit/ca2b64f7484f0f9f3f7ff0d45a9fcbcccbaf1e39)

Triggered by @kinnrai (72676584)
Logs: https://github.com/kinnrai/nixpkgs-review-gha/actions/runs/52548692520/attempts/2

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages marked as broken and skipped:

- xtool.tests.demo-simple
- xtool.tests.demo-tca
:x: 1 package failed to build:

- swiftpm.tests.swift-testing
:white_check_mark: 3 tests built:

- swiftformat.tests.format
- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.private-frameworks
:white_check_mark: 8 packages built:

- autokbisw
- dockutil
- needle
- swiftPackages.swiftpmHook
- swiftformat
- swiftpm
- xcodegen
- xtool
