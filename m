From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libeufin: fix and tidy source build
Date: Thu, 17 Dec 2026 10:40:06 +0000
Message-ID: <603615.c7803255176@nixpkgs.nixlore.dev>
In-Reply-To: <603615@nixpkgs.nixlore.dev>
References: <603615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603615#issuecomment-7803255176
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 9614d51d27e8ee7706401623066405e21a9bbef6 → acb0846a248aab9a1f92150c3c20c38a3d5980d0

Expand this for more details.
To reproduce this, run:
```sh
npb -s x86_64-linux --base 9614d51d27e8ee7706401623066405e21a9bbef6 --head 082643466abda56ec087bdb1279e1e1777d9c5ca --patch 082643466abda56ec087bdb1279e1e1777d9c5ca...acb0846a248aab9a1f92150c3c20c38a3d5980d0
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `libeufin`
