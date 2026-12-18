From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] shadow: 4.20.4 -> 4.20.5
Date: Fri, 18 Dec 2026 15:35:16 +0000
Message-ID: <603030.c7845154001@nixpkgs.nixlore.dev>
In-Reply-To: <603030@nixpkgs.nixlore.dev>
References: <603030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603030#issuecomment-7845154001
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · fea0b87a1312ee6edd6b75f06f8d1d37cccfe743 → 201489db8bab126105b3a144f1b864fba4672952
```sh
npb --no-merge -p shadow -s x86_64-linux -s aarch64-linux --base fea0b87a1312ee6edd6b75f06f8d1d37cccfe743 --head fea0b87a1312ee6edd6b75f06f8d1d37cccfe743 --patch fea0b87a1312ee6edd6b75f06f8d1d37cccfe743...201489db8bab126105b3a144f1b864fba4672952
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → 🚫 · 1 package
- `shadow.tests.shadow.system`

✅ → ✅ · 2 packages
- `shadow.tests.shadow.login`
- `shadow`

### `aarch64-linux`

🚫 → 🚫 · 1 package
- `shadow.tests.shadow.system`

✅ → ✅ · 2 packages
- `shadow.tests.shadow.login`
- `shadow`
