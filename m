From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengist: drop custom update script
Date: Fri, 18 Dec 2026 08:14:49 +0000
Message-ID: <604083.c7834625978@nixpkgs.nixlore.dev>
In-Reply-To: <604083@nixpkgs.nixlore.dev>
References: <604083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604083#issuecomment-7834625978
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#604083](https://github.com/NixOS/nixpkgs/pull/604083)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50253264679/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 8dfdd21a0508ab017d24e9c78d6a8202aafc0f53 → 34fa34a43a984471aefef93bf10ec634695cd835 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 8dfdd21a0508ab017d24e9c78d6a8202aafc0f53 --head 34fa34a43a984471aefef93bf10ec634695cd835
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

No changes.

---

---
### `x86_64-linux`

No changes.
