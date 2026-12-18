From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 342 -> 343
Date: Fri, 18 Dec 2026 21:47:57 +0000
Message-ID: <604417.c7854266938@nixpkgs.nixlore.dev>
In-Reply-To: <604417@nixpkgs.nixlore.dev>
References: <604417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604417#issuecomment-7854266938
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604417`
Commit: `80f12272613f3d5f1e321d3a69b2c2bb1e5619dd`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.toml
- tests.writers.data.yaml

  ✅ 32 packages built:

- diffoscopeMinimal
- tests.replaceVars.replaceVarsWith.succeeds
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.testers.testEqualContents.equalExe
- tests.testers.testEqualContents.emptyFileAndDir
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.nonExistentPath
- tests.substitute.legacySingleReplace
- tests.substitute.substitutions
- tests.testers.testEqualContents.fileDiff
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tests.testers.testEqualContents.unequalExeInDir
- tests.testers.testEqualContents.unequalExe
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.testers.testEqualContents.fileMissing
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tests.dotnet.use-dotnet-from-env.fallback
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.final-attrs.override-modifies-output
- tests.dotnet.final-attrs.check-output
- tests.dotnet.final-attrs.output-matches-const
- tests.dotnet.structured-attrs.check-output
- diffoscope
