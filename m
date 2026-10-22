From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.unittestCheckHook: add some structural flag support
Date: Thu, 22 Oct 2026 18:04:41 +0000
Message-ID: <525430.c6347727899@nixpkgs.nixlore.dev>
In-Reply-To: <525430@nixpkgs.nixlore.dev>
References: <525430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525430#issuecomment-6347727899
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261022180441.yvITH5zNrbpWieU6kCSi4r0XG6seu-1c1XVgnwy_T-4@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 525430 -ppython313Packages.unittestCheckHook -ppython313Packages.khanaa -ppython313Packages.kneaddata -ppython314Packages.unittestCheckHook -ppython314Packages.khanaa -ppython314Packages.kneaddata -apython313Packages.unittestCheckHook.tests -apython314Packages.unittestCheckHook.tests`
Commit: [`86843cbc620a3d7971dfd8233d23f035deb56e5f`](https://github.com/NixOS/nixpkgs/commit/86843cbc620a3d7971dfd8233d23f035deb56e5f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86843cbc620a3d7971dfd8233d23f035deb56e5f..pull/525430/head))
Merge: [`d31415de6e4a71fa46818c001d137ca4d5aefbba`](https://github.com/NixOS/nixpkgs/commit/d31415de6e4a71fa46818c001d137ca4d5aefbba)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/39444234776/attempts/8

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
