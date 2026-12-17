From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-brush: init at 2.34.0
Date: Thu, 17 Dec 2026 12:48:24 +0000
Message-ID: <590295.c7806435216@nixpkgs.nixlore.dev>
In-Reply-To: <590295@nixpkgs.nixlore.dev>
References: <590295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590295#issuecomment-7806435216
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `npb` result for [#590295](https://github.com/NixOS/nixpkgs/pull/590295)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/50054718916/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 80bff6481a27b0ce2db10c61162c2d596e7e536f → 218233af1e2498099549bac7f5db4ef25ddf7992 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 80bff6481a27b0ce2db10c61162c2d596e7e536f --head 218233af1e2498099549bac7f5db4ef25ddf7992
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ⏩ · 1 package
- `open-brush`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `open-brush`
