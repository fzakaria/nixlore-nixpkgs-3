From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ocrmypdf: 17.14.2 -> 17.15.1
Date: Thu, 17 Dec 2026 11:14:09 +0000
Message-ID: <602577.c7804098078@nixpkgs.nixlore.dev>
In-Reply-To: <602577@nixpkgs.nixlore.dev>
References: <602577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602577#issuecomment-7804098078
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111409.oJJF0cUVfmWrcC_Y1CNeiOSIwGUKCdFyjfyp4o6kHUs@z>

#### [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 5f22a9c3ef4d59bc22adf0812afa7b6b2128ba6c → 9d32eeb39a3ef7752de2d9eeb8680fe1bbb0d632

Expand this for more info

To reproduce this, run:
```sh
npb -s x86_64-linux --base 5f22a9c3ef4d59bc22adf0812afa7b6b2128ba6c --head 5f22a9c3ef4d59bc22adf0812afa7b6b2128ba6c --patch 5f22a9c3ef4d59bc22adf0812afa7b6b2128ba6c...9d32eeb39a3ef7752de2d9eeb8680fe1bbb0d632
```
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ❌ · 1 package
- `scantpaper`

✅ → ✅ · 4 packages (3 unique)
- `ocrmypdf` = `python314Packages.ocrmypdf`
- `paperless-ngx.tests.paperless`
- `paperless-ngx`

➖ → ✅ · 2 packages
- `python314Packages.python-sane`
- `python315Packages.python-sane`

❌ → ➖ · 2 packages
- `python314Packages.sane`
- `python315Packages.sane`

🚫 → ✅ · 1 package
- `ocrfeeder`
