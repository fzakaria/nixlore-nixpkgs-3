From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsodium: 1.0.22-unstable-2026-12-12 -> 1.0.23-unstable-2026-12-22
Date: Wed, 23 Dec 2026 19:22:33 +0000
Message-ID: <606508.c8005739077@nixpkgs.nixlore.dev>
In-Reply-To: <606508@nixpkgs.nixlore.dev>
References: <606508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606508#issuecomment-8005739077
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · a33491696bfdcf00d62a2dbff7fbfe5effb0166c → 3e517f4b924143f42e2d910403784c8b5fc9abd1
```sh
npb -p libsodium -p python3Packages.pynacl -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base a33491696bfdcf00d62a2dbff7fbfe5effb0166c --head 3e517f4b924143f42e2d910403784c8b5fc9abd1
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `libsodium.tests.pkg-config`
- `libsodium`
- `python3Packages.pynacl`
