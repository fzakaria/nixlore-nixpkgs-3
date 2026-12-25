From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.packaging: 26.3 -> 26.4
Date: Fri, 25 Dec 2026 01:52:49 +0000
Message-ID: <604794.c8052677349@nixpkgs.nixlore.dev>
In-Reply-To: <604794@nixpkgs.nixlore.dev>
References: <604794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604794#issuecomment-8052677349
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · a33491696bfdcf00d62a2dbff7fbfe5effb0166c → aafcb16f4fae050026038431d29314db3e6bb2b6
```sh
npb -p python3Packages.packaging -p python3Packages.nab -s x86_64-linux -s aarch64-linux --base a33491696bfdcf00d62a2dbff7fbfe5effb0166c --head aafcb16f4fae050026038431d29314db3e6bb2b6
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `python3Packages.nab`
- `python3Packages.packaging`

❌ → ✅ · 1 package
- `python3Packages.packaging.tests`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `python3Packages.nab`
- `python3Packages.packaging`

❌ → ✅ · 1 package
- `python3Packages.packaging.tests`

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · a33491696bfdcf00d62a2dbff7fbfe5effb0166c → aafcb16f4fae050026038431d29314db3e6bb2b6
```sh
npb -p python3Packages.packaging -p python3Packages.nab -s aarch64-darwin --base a33491696bfdcf00d62a2dbff7fbfe5effb0166c --head aafcb16f4fae050026038431d29314db3e6bb2b6
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

🚫 → 🚫 · 1 package
- `python3Packages.nab`

✅ → ✅ · 1 package
- `python3Packages.packaging`

❌ → ✅ · 1 package
- `python3Packages.packaging.tests`
