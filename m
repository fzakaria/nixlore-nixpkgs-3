From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 343 -> 344
Date: Sat, 02 Jan 2027 01:35:28 +0000
Message-ID: <610339.c8295876240@nixpkgs.nixlore.dev>
In-Reply-To: <610339@nixpkgs.nixlore.dev>
References: <610339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610339#issuecomment-8295876240
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · f6993b3cf00fa1530b89f04d8f0a27998c535929 → 48029638766d0f58681b001982f53f8ce9c11e13
```sh
npb -s x86_64-linux -s aarch64-linux --base f6993b3cf00fa1530b89f04d8f0a27998c535929 --head fcaad4e922f595294be782b8828490fb4f55d107 --patch fcaad4e922f595294be782b8828490fb4f55d107...48029638766d0f58681b001982f53f8ce9c11e13
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`

### `aarch64-linux`

✅ → ✅ · 35 packages
- `diffoscopeMinimal`
- `diffoscope`
- `tests.dotnet.final-attrs.check-output`
- `tests.dotnet.final-attrs.output-matches-const`
- `tests.dotnet.final-attrs.override-has-no-effect`
- `tests.dotnet.final-attrs.override-modifies-output`
- `tests.dotnet.structured-attrs.check-output`
- `tests.dotnet.use-dotnet-from-env.fallback`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-path-env`
- `tests.dotnet.use-dotnet-from-env.use-dotnet-root-env`
- `tests.replaceVars.replaceVars.succeeds-with-exemption`
- `tests.replaceVars.replaceVars.succeeds`
- `tests.replaceVars.replaceVarsWith.succeeds-with-exemption`
- `tests.replaceVars.replaceVarsWith.succeeds`
- `tests.substitute.legacySingleArg`
- `tests.substitute.legacySingleReplace`
- `tests.substitute.legacyString`
- `tests.substitute.legacyVar`
- `tests.substitute.substitutions`
- `tests.testers.testEqualContents.emptyFileAndDir`
- `tests.testers.testEqualContents.equalDir`
- `tests.testers.testEqualContents.equalExe`
- `tests.testers.testEqualContents.fileDiff`
- `tests.testers.testEqualContents.fileMissing`
- `tests.testers.testEqualContents.nonExistentPath`
- `tests.testers.testEqualContents.unequalExeInDir`
- `tests.testers.testEqualContents.unequalExe`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths`
- `tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs`
- `tests.trivial-builders.symlinkJoin.symlinkJoin`
- `tests.writers.data.json`
- `tests.writers.data.toml`
- `tests.writers.data.yaml`
