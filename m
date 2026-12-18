From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] opengist: drop custom update script
Date: Fri, 18 Dec 2026 11:22:09 +0000
Message-ID: <604160.c7838882841@nixpkgs.nixlore.dev>
In-Reply-To: <604160@nixpkgs.nixlore.dev>
References: <604160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604160#issuecomment-7838882841
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#604160](https://github.com/NixOS/nixpkgs/pull/604160)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50283633206/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · fb234d94ba4622bcf6e7d844f7612dd919aee81c → 8d069dc870e68b0d032d43313dece4b6bc2a2e2f (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base fb234d94ba4622bcf6e7d844f7612dd919aee81c --head 8d069dc870e68b0d032d43313dece4b6bc2a2e2f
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
