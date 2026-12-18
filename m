From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ani-cli: 5.1 -> 5.2, add yvnth as maintainer
Date: Fri, 18 Dec 2026 15:05:41 +0000
Message-ID: <604240.r6412782022@nixpkgs.nixlore.dev>
In-Reply-To: <604240@nixpkgs.nixlore.dev>
References: <604240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604240#pullrequestreview-6412782022
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## Commentary

LGTM!

## Checklists

Updated package review checklist
Based on https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-updates

- [x] Package versioning matches [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning)
- [x] Package name meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Commit text meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)
- [x] Maintainers notified
- [x] Metadata meets [guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes)
    - [x] Description (one sentence, no leading definite article, no package name, no terminal punctuation, factual)
    - [x] License (set and matches upstream)
    - [x] Source provenance (set if not building from source)
    - [x] Main program (set if appropriate)
    - [x] Maintainers set
- [x] Verify any changes to upstream source
- [x] Non-trivial packaging decisions documented
- [x] Patches upstreamed where possible
- [x] Typo &c. check
- [x] Checked with [`npb`](https://github.com/samestep/npb)
- [ ] Executables verified

## [`npb`](https://github.com/samestep/npb/tree/v1.3.0) · 1e69be93f90631933f1b6cb823bc985c152d2575 → 1e69be93f90631933f1b6cb823bc985c152d2575\*
```sh
npb -s aarch64-linux --base 1e69be93f90631933f1b6cb823bc985c152d2575 --head 1e69be93f90631933f1b6cb823bc985c152d2575 --patch cda4861446c00e2ec4962d0fd10cfc110ccc82a0...e1bdde1071024e15c802ef93ebfc7d148a7832a3
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 1 package
- `ani-cli`

<small>[My Nixpkgs reviewing templates](https://gist.github.com/me-and/a936c8a1b6f515d0fa261383e8344538)</small>

Reviewed-by: me-and <me-and@users.noreply.github.com>
