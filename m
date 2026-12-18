From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] repath-studio: 0.4.31 -> 0.4.32
Date: Fri, 18 Dec 2026 10:18:21 +0000
Message-ID: <604129.c7837453783@nixpkgs.nixlore.dev>
In-Reply-To: <604129@nixpkgs.nixlore.dev>
References: <604129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604129#issuecomment-7837453783
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `npb` result for [#604129](https://github.com/NixOS/nixpkgs/pull/604129)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50271807047/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ef2acfe662819ffca5bd6c59559ecd4679b2b568 → 320824252d1fa83ff232afe6e0c1172011f25223 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ef2acfe662819ffca5bd6c59559ecd4679b2b568 --head 320824252d1fa83ff232afe6e0c1172011f25223
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 3 packages
- `repath-studio.tests.repath-studio`
- `repath-studio.tests.unit`
- `repath-studio`

---

---
### `x86_64-linux`

✅ → 🚫 · 3 packages
- `repath-studio.tests.repath-studio`
- `repath-studio.tests.unit`
- `repath-studio`
