From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blink-qt: 7.1.3 -> 7.4.0; update dependencies
Date: Mon, 21 Dec 2026 09:28:00 +0000
Message-ID: <605391.c7907630387@nixpkgs.nixlore.dev>
In-Reply-To: <605391@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391#issuecomment-7907630387
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605391](https://github.com/NixOS/nixpkgs/pull/605391)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50767996191/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · fc36828f4cb4353dccec24f0cb2e6a9570d3f778 → 8528568a67366fc5fcf2f15aa0bfa06d47f87729 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base fc36828f4cb4353dccec24f0cb2e6a9570d3f778 --head 8528568a67366fc5fcf2f15aa0bfa06d47f87729
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 8 packages
- `blink-qt`
- `python313Packages.python3-gnutls`
- `python313Packages.python3-sipsimple`
- `python313Packages.python3-xcaplib`
- `python314Packages.python3-gnutls`
- `python314Packages.python3-sipsimple`
- `python314Packages.python3-xcaplib`
- `sylkserver`

---

---
### `x86_64-linux`

✅ → ✅ · 8 packages
- `blink-qt`
- `python313Packages.python3-gnutls`
- `python313Packages.python3-sipsimple`
- `python313Packages.python3-xcaplib`
- `python314Packages.python3-gnutls`
- `python314Packages.python3-sipsimple`
- `python314Packages.python3-xcaplib`
- `sylkserver`
