From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdfind: add xxhash support
Date: Fri, 18 Dec 2026 14:51:21 +0000
Message-ID: <604239.c7843971076@nixpkgs.nixlore.dev>
In-Reply-To: <604239@nixpkgs.nixlore.dev>
References: <604239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604239#issuecomment-7843971076
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With an extra commit to let me build `cryptpad.tests.cryptpad` without needing KVM, and which I'll make a separate PR for:

## [`npb`](https://github.com/samestep/npb/tree/v1.3.0) · 1e69be93f90631933f1b6cb823bc985c152d2575 → 6eef27c9b6d55af6bbd993465d80e0ad77c17bd6
```sh
npb -s aarch64-linux --base 1e69be93f90631933f1b6cb823bc985c152d2575 --head 6eef27c9b6d55af6bbd993465d80e0ad77c17bd6
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 4 packages
- `cryptpad.tests.cryptpad`
- `cryptpad`
- `linux-firmware`
- `rdfind`
