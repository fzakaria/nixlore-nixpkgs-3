From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] repath-studio: 0.4.31 -> 0.4.32
Date: Fri, 18 Dec 2026 10:56:52 +0000
Message-ID: <604129.c7838309860@nixpkgs.nixlore.dev>
In-Reply-To: <604129@nixpkgs.nixlore.dev>
References: <604129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604129#issuecomment-7838309860
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · ef2acfe662819ffca5bd6c59559ecd4679b2b568 → 84fa545ee038391ae0ed95ce522b5566161572b2

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base ef2acfe662819ffca5bd6c59559ecd4679b2b568 --head ef2acfe662819ffca5bd6c59559ecd4679b2b568 --patch ef2acfe662819ffca5bd6c59559ecd4679b2b568...84fa545ee038391ae0ed95ce522b5566161572b2
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `repath-studio.tests.repath-studio`
- `repath-studio.tests.unit`
- `repath-studio`
