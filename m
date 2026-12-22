From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.56.1 -> 2.98.0
Date: Tue, 22 Dec 2026 09:03:04 +0000
Message-ID: <605663.c7944542474@nixpkgs.nixlore.dev>
In-Reply-To: <605663@nixpkgs.nixlore.dev>
References: <605663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605663#issuecomment-7944542474
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And the git packages on their own for aarch64-linux

## [`npb`](https://github.com/samestep/npb/tree/v1.3.0) · 1e69be93f90631933f1b6cb823bc985c152d2575 → e2dfb788bac6626a67918e7a8563b890804641c0
```sh
npb --no-tests -p gitMinimal -p git -p gitSVN -p gitFull -s aarch64-linux --base 1e69be93f90631933f1b6cb823bc985c152d2575 --head 1e69be93f90631933f1b6cb823bc985c152d2575 --patch 1e69be93f90631933f1b6cb823bc985c152d2575...e2dfb788bac6626a67918e7a8563b890804641c0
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
- `gitFull`
- `gitMinimal`
- `gitSVN`
- `git`
