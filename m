From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moon: fix build with rust 1.100
Date: Mon, 28 Dec 2026 20:52:29 +0000
Message-ID: <608577.c8163952770@nixpkgs.nixlore.dev>
In-Reply-To: <608577@nixpkgs.nixlore.dev>
References: <608577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608577#issuecomment-8163952770
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 115ef020f42ed6b8b55ee317ee6f5144700d5aeb → 92fc641bc6a6307697839f624471db8b0cc3e695
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 115ef020f42ed6b8b55ee317ee6f5144700d5aeb --head e6a8588e0d887178b566ed125f4c775341763ac7 --patch e6a8588e0d887178b566ed125f4c775341763ac7...92fc641bc6a6307697839f624471db8b0cc3e695
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 1 package
- `moon`

### `aarch64-linux`

❌ → ✅ · 1 package
- `moon`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `moon`
