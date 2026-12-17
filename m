From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: 9.3 -> 9.4
Date: Thu, 17 Dec 2026 22:36:58 +0000
Message-ID: <603956.c7823396722@nixpkgs.nixlore.dev>
In-Reply-To: <603956@nixpkgs.nixlore.dev>
References: <603956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603956#issuecomment-7823396722
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603956`
Commit: `88f80043f7bbc24784051202efa4b74374c29be0`

---
### `x86_64-linux`

  ⏩ 8 packages marked as broken and skipped:

- tests.hardeningFlags-clang.allExplicitDisabledRelRO
- tests.hardeningFlags-clang.fortify3ExplicitEnabled
- tests.hardeningFlags-clang.relROExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionExplicitEnabled
- tests.hardeningFlags-gcc.allExplicitDisabledRelRO
- tests.hardeningFlags-gcc.relROExplicitDisabled
- tests.hardeningFlags.allExplicitDisabledRelRO
- tests.hardeningFlags.relROExplicitDisabled

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- git-buildpackage

  ✅ 106 packages built:

- nano
- tattoy
- cvsq
- cvs
- nix-prefetch-cvs
- crip
- cvs-fast-export
- cvsps
- debian-devscripts
- tests.hardeningFlags-clang.allExplicitDisabledStackClashProtection
- tests.hardeningFlags-clang.bindNowExplicitEnabled
- tests.hardeningFlags-clang.allExplicitDisabledBindNow
- tests.hardeningFlags-clang.fortify1ExplicitDisabledCmdlineEnabled
- tests.hardeningFlags-clang.fortify3EnabledEnvEnablesFortify1
- tests.hardeningFlags-clang.fortify1ExplicitEnabledCmdlineDisabled
- tests.hardeningFlags-clang.bindNowExplicitDisabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabledDoesntDisableFortify
- tests.hardeningFlags-clang.allExplicitDisabledStackProtector
- tests.hardeningFlags-clang.fortify3StdenvUnsuppDoesntUnsuppFortify1
- tests.hardeningFlags-clang.fortifyExplicitDisabled
- tests.hardeningFlags-clang.allExplicitDisabledFortify
- tests.hardeningFlags-clang.fortifyExplicitEnabled
- tests.hardeningFlags-clang.fortify3ExplicitDisabled
- tests.hardeningFlags-clang.fortify3StdenvUnsupp
- tests.hardeningFlags-clang.pieAlwaysEnabled
- tests.hardeningFlags-clang.sfa1explicitDisabledDisablesSfa3
- tests.hardeningFlags-clang.sfa1StdenvUnsupp
- tests.hardeningFlags-clang.fortifyExplicitDisabledDisablesFortify3
- tests.hardeningFlags-clang.sfa3EnabledEnvEnablesSfa1
- tests.hardeningFlags-clang.sfa1explicitEnabled
- tests.hardeningFlags-clang.fortifyEnabledEnvDoesntEnableFortify3
- tests.hardeningFlags-clang.sfa1EnabledEnvDoesntEnableSfa3
- tests.hardeningFlags-clang.sfa1explicitEnabledDoesntProtectDefLen1
- tests.hardeningFlags-clang.sfa3explicitDisabledDoesntDisableSfa1
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.relROExplicitEnabled
- tests.hardeningFlags-clang.sfa3explicitEnabledDoesntProtectCorrectFlex
- tests.hardeningFlags-clang.stackProtectorExplicitEnabled
- tests.hardeningFlags-clang.stackProtectorRedisabledEnv
- tests.hardeningFlags-clang.stackProtectorExplicitDisabled
- tests.hardeningFlags-clang.stackProtectorReenabledEnv
- tests.hardeningFlags-clang.stackProtectorReenabledFromAllEnv
- tests.hardeningFlags-clang.sfa3explicitEnabledProtectsDefLen1
- tests.hardeningFlags-clang.stackProtectorUnsupportedEnabledEnv
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags.allExplicitDisabledBindNow (tests.hardeningFlags-gcc.allExplicitDisabledBindNow)
- tests.hardeningFlags.allExplicitDisabledStackProtector (tests.hardeningFlags-gcc.allExplicitDisabledStackProtector)
- tests.hardeningFlags.bindNowExplicitDisabled (tests.hardeningFlags-gcc.bindNowExplicitDisabled)
- tests.hardeningFlags.bindNowExplicitEnabled (tests.hardeningFlags-gcc.bindNowExplicitEnabled)
- tests.hardeningFlags-clang.sfa3StdenvUnsuppDoesntUnsuppSfa1
- tests.hardeningFlags.fortify1ExplicitDisabledCmdlineEnabled (tests.hardeningFlags-gcc.fortify1ExplicitDisabledCmdlineEnabled)
- tests.hardeningFlags.allExplicitDisabledStackClashProtection (tests.hardeningFlags-gcc.allExplicitDisabledStackClashProtection)
- tests.hardeningFlags-clang.fortifyStdenvUnsupp
- tests.hardeningFlags-clang.stackProtectorStdenvUnsupp
- tests.hardeningFlags.fortify3ExplicitEnabled (tests.hardeningFlags-gcc.fortify3ExplicitEnabled)
- tests.hardeningFlags.fortify3ExplicitDisabled (tests.hardeningFlags-gcc.fortify3ExplicitDisabled)
- tests.hardeningFlags-clang.sfa1StdenvUnsuppUnsupportsSfa3
- tests.hardeningFlags.fortifyEnabledEnvDoesntEnableFortify3 (tests.hardeningFlags-gcc.fortifyEnabledEnvDoesntEnableFortify3)
- tests.hardeningFlags.fortify3StdenvUnsupp (tests.hardeningFlags-gcc.fortify3StdenvUnsupp)
- tests.hardeningFlags.fortifyExplicitDisabledDisablesFortify3 (tests.hardeningFlags-gcc.fortifyExplicitDisabledDisablesFortify3)
- tests.hardeningFlags-clang.sfa1explicitDisabled
- tests.hardeningFlags-clang.sfa3StdenvUnsupp
- tests.hardeningFlags.fortifyStdenvUnsupp (tests.hardeningFlags-gcc.fortifyStdenvUnsupp)
- tests.hardeningFlags.pieAlwaysEnabled (tests.hardeningFlags-gcc.pieAlwaysEnabled)
- tests.hardeningFlags.fortifyExplicitEnabled (tests.hardeningFlags-gcc.fortifyExplicitEnabled)
- tests.hardeningFlags.fortify1ExplicitEnabledCmdlineDisabled (tests.hardeningFlags-gcc.fortify1ExplicitEnabledCmdlineDisabled)
- tests.hardeningFlags.fortify3ExplicitDisabledDoesntDisableFortify (tests.hardeningFlags-gcc.fortify3ExplicitDisabledDoesntDisableFortify)
- tests.hardeningFlags.relROExplicitEnabled (tests.hardeningFlags-gcc.relROExplicitEnabled)
- tests.hardeningFlags.sfa1explicitDisabled (tests.hardeningFlags-gcc.sfa1explicitDisabled)
- tests.hardeningFlags.sfa1explicitDisabledDisablesSfa3 (tests.hardeningFlags-gcc.sfa1explicitDisabledDisablesSfa3)
- tests.hardeningFlags.allExplicitDisabledFortify (tests.hardeningFlags-gcc.allExplicitDisabledFortify)
- tests.hardeningFlags.sfa1EnabledEnvDoesntEnableSfa3 (tests.hardeningFlags-gcc.sfa1EnabledEnvDoesntEnableSfa3)
- tests.hardeningFlags.sfa3EnabledEnvEnablesSfa1 (tests.hardeningFlags-gcc.sfa3EnabledEnvEnablesSfa1)
- tests.hardeningFlags.fortify3StdenvUnsuppDoesntUnsuppFortify1 (tests.hardeningFlags-gcc.fortify3StdenvUnsuppDoesntUnsuppFortify1)
- tests.hardeningFlags.sfa1StdenvUnsupp (tests.hardeningFlags-gcc.sfa1StdenvUnsupp)
- tests.hardeningFlags-clang.fortifyStdenvUnsuppUnsupportsFortify3
- tests.hardeningFlags.fortify3EnabledEnvEnablesFortify1 (tests.hardeningFlags-gcc.fortify3EnabledEnvEnablesFortify1)
- tests.hardeningFlags.sfa3explicitEnabledProtectsDefLen1 (tests.hardeningFlags-gcc.sfa3explicitEnabledProtectsDefLen1)
- tests.hardeningFlags.sfa3explicitEnabledDoesntProtectCorrectFlex (tests.hardeningFlags-gcc.sfa3explicitEnabledDoesntProtectCorrectFlex)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.sfa3explicitDisabledDoesntDisableSfa1 (tests.hardeningFlags-gcc.sfa3explicitDisabledDoesntDisableSfa1)
- tests.hardeningFlags.fortifyExplicitDisabled (tests.hardeningFlags-gcc.fortifyExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitDisabled (tests.hardeningFlags-gcc.stackProtectorExplicitDisabled)
- tests.hardeningFlags.stackProtectorRedisabledEnv (tests.hardeningFlags-gcc.stackProtectorRedisabledEnv)
- tests.hardeningFlags.stackProtectorReenabledEnv (tests.hardeningFlags-gcc.stackProtectorReenabledEnv)
- tests.hardeningFlags.stackProtectorReenabledFromAllEnv (tests.hardeningFlags-gcc.stackProtectorReenabledFromAllEnv)
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackProtectorExplicitEnabled (tests.hardeningFlags-gcc.stackProtectorExplicitEnabled)
- tests.hardeningFlags.sfa1explicitEnabledDoesntProtectDefLen1 (tests.hardeningFlags-gcc.sfa1explicitEnabledDoesntProtectDefLen1)
- tests.hardeningFlags.stackProtectorStdenvUnsupp (tests.hardeningFlags-gcc.stackProtectorStdenvUnsupp)
- tests.hardeningFlags.sfa1explicitEnabled (tests.hardeningFlags-gcc.sfa1explicitEnabled)
- tests.hardeningFlags.sfa1StdenvUnsuppUnsupportsSfa3 (tests.hardeningFlags-gcc.sfa1StdenvUnsuppUnsupportsSfa3)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.hardeningFlags.fortifyStdenvUnsuppUnsupportsFortify3 (tests.hardeningFlags-gcc.fortifyStdenvUnsuppUnsupportsFortify3)
- tests.hardeningFlags.stackProtectorUnsupportedEnabledEnv (tests.hardeningFlags-gcc.stackProtectorUnsupportedEnabledEnv)
- tests.hardeningFlags.sfa3StdenvUnsupp (tests.hardeningFlags-gcc.sfa3StdenvUnsupp)
- tests.hardeningFlags.sfa3StdenvUnsuppDoesntUnsuppSfa1 (tests.hardeningFlags-gcc.sfa3StdenvUnsuppDoesntUnsuppSfa1)
- ikiwiki-full
- nix-prefetch-scripts
- nix-update-source
- luarocks-packages-updater
- cabal2nix
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- tests.testers.nixosTest-example
- tests.testers.lycheeLinkCheck.network

---

git-buildpackage
<pre>tests/test_30_rpm_changelog.py .............                             [ 98%]
tests/test_31_uscan.py .                                                 [ 98%]
tests/test_RollbackDebianGitRepository.py ......                         [100%]

=================================== FAILURES ===================================
_________________ TestGitRepositoryCommitDir.test_long_reflog __________________

self = &lt;tests.test_28_gbp_git_repository_commit_dir.TestGitRepositoryCommitDir testMethod=test_long_reflog&gt;

    def test_long_reflog(self):
        &quot;&quot;&quot;Make sure we fail on onverly long msg resulting in an
        overly long reflog enry&quot;&quot;&quot;
&gt;       with self.assertRaises(GitRepositoryError):
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       AssertionError: GitRepositoryError not raised

tests/test_28_gbp_git_repository_commit_dir.py:27: AssertionError
=========================== short test summary info ============================
FAILED tests/test_28_gbp_git_repository_commit_dir.py::TestGitRepositoryCommitDir::test_long_reflog - AssertionError: GitRepositoryError not raised
==== 1 failed, 351 passed, 214 skipped, 2 deselected, 12 xfailed in 19.93s =====</pre>
