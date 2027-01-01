From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microsoft-gsl: 4.2.2 -> 5.0.1, fix build with clang
Date: Fri, 01 Jan 2027 16:00:04 +0000
Message-ID: <607742.c8284980887@nixpkgs.nixlore.dev>
In-Reply-To: <607742@nixpkgs.nixlore.dev>
References: <607742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607742#issuecomment-8284980887
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 90e04eff4a377574e20bfbb6e4f53226566729ef → 429f2844b3dde622972a5cc31fba6baaf61fdd7e

Generated using [`npb-gha`](https://github.com/iedame/npb-gha)
```sh
npb --no-merge -p microsoft-gsl -p onnxruntime -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 90e04eff4a377574e20bfbb6e4f53226566729ef --head 429f2844b3dde622972a5cc31fba6baaf61fdd7e
```
Logs: https://github.com/iedame/npb-gha/actions/runs/53126494117/attempts/1 (Linux), https://github.com/iedame/npb-gha/actions/runs/53151165789/attempts/1 (macOS)

Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 1 package
- `onnxruntime`

🚫 → 🚫 · 1 package
- `onnxruntime.tests.python`

✅ → ✅ · 2 packages
- `microsoft-gsl.tests.cmake-config`
- `microsoft-gsl`

### `aarch64-linux`

✅ → ✅ · 4 packages
- `microsoft-gsl.tests.cmake-config`
- `microsoft-gsl`
- `onnxruntime.tests.python`
- `onnxruntime`

### `aarch64-darwin`

🚫 → ✅ · 3 packages
- `microsoft-gsl.tests.cmake-config`
- `onnxruntime.tests.python`
- `onnxruntime`

❌ → ✅ · 1 package
- `microsoft-gsl`
