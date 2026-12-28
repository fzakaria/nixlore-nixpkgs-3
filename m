From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreqos: pin BPF clang/llvm to llvmPackages_21
Date: Mon, 28 Dec 2026 14:44:30 +0000
Message-ID: <608517.c8153946884@nixpkgs.nixlore.dev>
In-Reply-To: <608517@nixpkgs.nixlore.dev>
References: <608517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608517#issuecomment-8153946884
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · de11674b541c6e319600d9c5c51154757bfcd1ee → d6afde7bc14bbcec439bc7a144fe9f94a2f2c09b

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base de11674b541c6e319600d9c5c51154757bfcd1ee --head de11674b541c6e319600d9c5c51154757bfcd1ee --patch de11674b541c6e319600d9c5c51154757bfcd1ee...d6afde7bc14bbcec439bc7a144fe9f94a2f2c09b
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `libreqos`

❌ → ✅ · 1 package
- `libreqos.tests.libreqos`
