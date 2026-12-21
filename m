From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alps: 1.3.1 -> 1.4.2
Date: Mon, 21 Dec 2026 10:52:03 +0000
Message-ID: <605422.c7909662711@nixpkgs.nixlore.dev>
In-Reply-To: <605422@nixpkgs.nixlore.dev>
References: <605422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605422#issuecomment-7909662711
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#605422](https://github.com/NixOS/nixpkgs/pull/605422)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50781621563/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ffd1e2423caa3b4a926a938f26885c6b3dab002f → 5e7dc48470e5af8250586787442f00a82ae5f003 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base ffd1e2423caa3b4a926a938f26885c6b3dab002f --head 5e7dc48470e5af8250586787442f00a82ae5f003
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

✅ → ✅ · 2 packages
- `alps.tests.alps`
- `alps`

---

---
### `x86_64-linux`

✅ → ✅ · 2 packages
- `alps.tests.alps`
- `alps`
