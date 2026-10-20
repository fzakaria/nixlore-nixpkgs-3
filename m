From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Tue, 20 Oct 2026 18:04:14 +0000
Message-ID: <525430.c6297687479@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#issuecomment-6297687479
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020180414.2orJz5zLdByjbE7VVoVkuVEWlGhhE27Q2y-LIiN4pX8@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 525430 -ppython313Packages.unittestCheckHook -ppython313Packages.khanaa -ppython313Packages.kneaddata -ppython314Packages.unittestCheckHook -ppython314Packages.khanaa -ppython314Packages.kneaddata -apython313Packages.unittestCheckHook.tests -apython314Packages.unittestCheckHook.tests`
Commit: [`8c100983cda0e0b3304ace5333b259c73b78a3e8`](https://github.com/NixOS/nixpkgs/commit/8c100983cda0e0b3304ace5333b259c73b78a3e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c100983cda0e0b3304ace5333b259c73b78a3e8..pull/525430/head))
Merge: [`aa35c2e3aa9185092778f83994c857e059c6b8b4`](https://github.com/NixOS/nixpkgs/commit/aa35c2e3aa9185092778f83994c857e059c6b8b4)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/39444234776/attempts/3

---
### `x86_64-linux`
:white_check_mark: 22 packages built:

- python313Packages.khanaa
- python313Packages.kneaddata
- python313Packages.unittestCheckHook
- python313Packages.unittestCheckHook.tests.test-khanaa
- python313Packages.unittestCheckHook.tests.test-khanaa-disabledTests
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob
- python313Packages.unittestCheckHook.tests.test-khanaa-enabledTests
- python313Packages.unittestCheckHook.tests.test-khanaa-unittestFilePattern
- python313Packages.unittestCheckHook.tests.test-khanaa-unittestStartDir
- python314Packages.khanaa
- python314Packages.kneaddata
- python314Packages.unittestCheckHook
- python314Packages.unittestCheckHook.tests.test-khanaa
- python314Packages.unittestCheckHook.tests.test-khanaa-disabledTests
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob
- python314Packages.unittestCheckHook.tests.test-khanaa-enabledTests
- python314Packages.unittestCheckHook.tests.test-khanaa-unittestFilePattern
- python314Packages.unittestCheckHook.tests.test-khanaa-unittestStartDir

---
### `aarch64-linux`
:white_check_mark: 22 packages built:

- python313Packages.khanaa
- python313Packages.kneaddata
- python313Packages.unittestCheckHook
- python313Packages.unittestCheckHook.tests.test-khanaa
- python313Packages.unittestCheckHook.tests.test-khanaa-disabledTests
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob
- python313Packages.unittestCheckHook.tests.test-khanaa-enabledTests
- python313Packages.unittestCheckHook.tests.test-khanaa-unittestFilePattern
- python313Packages.unittestCheckHook.tests.test-khanaa-unittestStartDir
- python314Packages.khanaa
- python314Packages.kneaddata
- python314Packages.unittestCheckHook
- python314Packages.unittestCheckHook.tests.test-khanaa
- python314Packages.unittestCheckHook.tests.test-khanaa-disabledTests
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob
- python314Packages.unittestCheckHook.tests.test-khanaa-enabledTests
- python314Packages.unittestCheckHook.tests.test-khanaa-unittestFilePattern
- python314Packages.unittestCheckHook.tests.test-khanaa-unittestStartDir

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 22 packages built:

- python313Packages.khanaa
- python313Packages.kneaddata
- python313Packages.unittestCheckHook
- python313Packages.unittestCheckHook.tests.test-khanaa
- python313Packages.unittestCheckHook.tests.test-khanaa-disabledTests
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null
- python313Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob
- python313Packages.unittestCheckHook.tests.test-khanaa-enabledTests
- python313Packages.unittestCheckHook.tests.test-khanaa-unittestFilePattern
- python313Packages.unittestCheckHook.tests.test-khanaa-unittestStartDir
- python314Packages.khanaa
- python314Packages.kneaddata
- python314Packages.unittestCheckHook
- python314Packages.unittestCheckHook.tests.test-khanaa
- python314Packages.unittestCheckHook.tests.test-khanaa-disabledTests
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-null
- python314Packages.unittestCheckHook.tests.test-khanaa-dontUseUnittestDiscover-enabledTestPaths-unmatched-glob
- python314Packages.unittestCheckHook.tests.test-khanaa-enabledTests
- python314Packages.unittestCheckHook.tests.test-khanaa-unittestFilePattern
- python314Packages.unittestCheckHook.tests.test-khanaa-unittestStartDir
