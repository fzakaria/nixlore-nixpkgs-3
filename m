From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftPackages.swiftpmHook: pass framework search paths to the linker
Date: Tue, 29 Dec 2026 16:20:01 +0000
Message-ID: <608940.c8191997689@nixpkgs.nixlore.dev>
In-Reply-To: <608940@nixpkgs.nixlore.dev>
References: <608940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608940#issuecomment-8191997689
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f30609a`](https://github.com/Defelo/nixpkgs-review-gha/commit/f30609a21623c2f1c38db22c75e1982bf927f2fd))

Command: `nixpkgs-review pr 608940 --tests`
Commit: [`f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9`](https://github.com/NixOS/nixpkgs/commit/f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f857b56dfbe5337a46cbeeecac6c2f2dd2f954a9..pull/608940/head))
Merge: [`ca2b64f7484f0f9f3f7ff0d45a9fcbcccbaf1e39`](https://github.com/NixOS/nixpkgs/commit/ca2b64f7484f0f9f3f7ff0d45a9fcbcccbaf1e39)

Triggered by @kinnrai (72676584)
Logs: https://github.com/kinnrai/nixpkgs-review-gha/actions/runs/52548518852/attempts/1

---
### `x86_64-linux`
:fast_forward: 6 packages marked as broken and skipped:

- swiftPackages.swiftpm.tests.backdeploy-references-stdlib
- swiftPackages.swiftpm.tests.private-frameworks
- swiftPackages.swiftpm.tests.swift-testing
- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.private-frameworks
- swiftpm.tests.swift-testing
:x: 2 packages failed to build:

- xtool.tests.demo-simple
- xtool.tests.demo-tca
:white_check_mark: 8 tests built:

- swift.tests.cxx-interop (swiftPackages.swift.tests.cxx-interop)
- swift.tests.cxx-interop-lld (swiftPackages.swift.tests.cxx-interop-lld)
- swift.tests.differentiation (swiftPackages.swift.tests.differentiation)
- swift.tests.foundation-macros (swiftPackages.swift.tests.foundation-macros)
- swift.tests.repl (swiftPackages.swift.tests.repl)
- swift.tests.scripting (swiftPackages.swift.tests.scripting)
- swift.tests.swift-testing (swiftPackages.swift.tests.swift-testing)
- swiftformat.tests.format
:white_check_mark: 17 packages built:

- codexbar
- age-plugin-se
- open-apple-macros
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- protoc-gen-swift
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- cgtcalc
- swift-format (swiftPackages.swift-format)
- swiftPackages.swiftly
- swiftpm (swiftPackages.swiftpm)
- swiftPackages.swiftpmHook
- swiftformat
- unxip
- xtool
- mask
- swiftPackages.swift-docc

---
### `aarch64-linux`
:fast_forward: 6 packages marked as broken and skipped:

- swiftPackages.swiftpm.tests.backdeploy-references-stdlib
- swiftPackages.swiftpm.tests.private-frameworks
- swiftPackages.swiftpm.tests.swift-testing
- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.private-frameworks
- swiftpm.tests.swift-testing
:x: 2 packages failed to build:

- xtool.tests.demo-simple
- xtool.tests.demo-tca
:white_check_mark: 8 tests built:

- swift.tests.cxx-interop (swiftPackages.swift.tests.cxx-interop)
- swift.tests.cxx-interop-lld (swiftPackages.swift.tests.cxx-interop-lld)
- swift.tests.foundation-macros (swiftPackages.swift.tests.foundation-macros)
- swift.tests.repl (swiftPackages.swift.tests.repl)
- swift.tests.scripting (swiftPackages.swift.tests.scripting)
- swift.tests.swift-testing (swiftPackages.swift.tests.swift-testing)
- swift.tests.differentiation (swiftPackages.swift.tests.differentiation)
- swiftformat.tests.format
:white_check_mark: 17 packages built:

- codexbar
- cgtcalc
- open-apple-macros
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- protoc-gen-swift
- sourcekit-lsp (swiftPackages.sourcekit-lsp)
- swift (swiftPackages.swift)
- swift-format (swiftPackages.swift-format)
- age-plugin-se
- swiftPackages.swiftly
- swiftpm (swiftPackages.swiftpm)
- swiftPackages.swiftpmHook
- swiftformat
- unxip
- xtool
- swiftPackages.swift-docc
- mask
