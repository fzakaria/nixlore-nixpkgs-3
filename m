From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: disable LTO to avoid build timeouts
Date: Tue, 29 Dec 2026 16:05:39 +0000
Message-ID: <608961.c8191581209@nixpkgs.nixlore.dev>
In-Reply-To: <608961@nixpkgs.nixlore.dev>
References: <608961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608961#issuecomment-8191581209
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · b3e6624abfeb3d70eedc1e331b1d35842e24246e → ae4d89ed9e1f485d61aa1f8cb830794c0e655e8a

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base b3e6624abfeb3d70eedc1e331b1d35842e24246e --head 4985d5cb18c4280ae89f4a3212c6db865c7a87f0 --patch 4985d5cb18c4280ae89f4a3212c6db865c7a87f0...ae4d89ed9e1f485d61aa1f8cb830794c0e655e8a
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `stencila.tests.basic`
- `stencila`

Executed in 34.50 mins
