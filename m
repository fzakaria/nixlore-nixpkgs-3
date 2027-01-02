From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: fix build on darwin
Date: Sat, 02 Jan 2027 09:35:03 +0000
Message-ID: <610490.c8303842255@nixpkgs.nixlore.dev>
In-Reply-To: <610490@nixpkgs.nixlore.dev>
References: <610490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610490#issuecomment-8303842255
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 4f692d4a709455902d20b739ee1c787567476e61 → cf211bc6d751d0d90a19658bba18e5edcf567712

Generated using [`npb-gha`](https://github.com/iedame/npb-gha) ([`2fd1723`](https://github.com/iedame/npb-gha/commit/2fd172386cda62745aba0fdbcba60093f0383c3a))
```sh
npb --no-merge -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 4f692d4a709455902d20b739ee1c787567476e61 --head cf211bc6d751d0d90a19658bba18e5edcf567712
```
Commit: [`eb4c777e1d73f10834353dfa6cf229f7c758397d`](https://github.com/NixOS/nixpkgs/commit/eb4c777e1d73f10834353dfa6cf229f7c758397d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb4c777e1d73f10834353dfa6cf229f7c758397d..pull/610490/head))

Logs: https://github.com/iedame/npb-gha/actions/runs/53276684272/attempts/1

Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 7 packages (5 unique)
- `mumble.tests.connectivity` = `murmur.tests.connectivity` = `mumble_overlay.tests.connectivity`
- `mumble_overlay`
- `mumble`
- `murmur`
- `wahay`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `mumble`
- `murmur`
- `wahay`

❔ → ❔ · 2 packages (1 unique)
- `mumble.tests.connectivity` = `murmur.tests.connectivity`

### `aarch64-darwin` (sandbox = relaxed)

❌ → ✅ · 1 package
- `mumble`

❔ → ❔ · 1 package
- `mumble.tests.connectivity`
