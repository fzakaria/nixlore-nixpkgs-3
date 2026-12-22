From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notion-app: (linux) init at 7.49.0
Date: Tue, 22 Dec 2026 19:40:10 +0000
Message-ID: <606056.c7965039444@nixpkgs.nixlore.dev>
In-Reply-To: <606056@nixpkgs.nixlore.dev>
References: <606056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606056#issuecomment-7965039444
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222194010.T0d-vmAQjjoRH0d3MisI-dKX_aELFmom2m9YKpvGyAw@z>

## :white_check_mark: `npb` result for [#606056](https://github.com/NixOS/nixpkgs/pull/606056)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/51149071899/attempts/1

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 5a700bfd36e136fcf3458fd19a896fdda3efd891 → 349b635e6203c54f864eefe9da8d50d62121b3c4 (`aarch64-linux`, `x86_64-linux`)

Expand this for more info

To reproduce this, run:
```sh
npb -s aarch64-linux -s x86_64-linux --base 5a700bfd36e136fcf3458fd19a896fdda3efd891 --head 349b635e6203c54f864eefe9da8d50d62121b3c4
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

---
### `aarch64-linux`

➖ → ✅ · 1 package
- `notion-desktop`

---

---
### `x86_64-linux`

➖ → ✅ · 1 package
- `notion-desktop`
