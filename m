From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cement: fix build
Date: Thu, 31 Dec 2026 15:10:21 +0000
Message-ID: <609852.c8257691463@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852#issuecomment-8257691463
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231151021.XXDAyFJWk28OHz4Vys_qaKonoY07Xj0VHzqNfAgt0yA@z>

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 333dbbe5c4801814c26aab564f0f4f5c91040650 → 337bb4711689a4b22e4044afb4d88773583d48c6
```sh
npb -s aarch64-darwin --base 333dbbe5c4801814c26aab564f0f4f5c91040650 --head b512f4b29e46be295b43e30aab7152b4ea0539a0 --patch b512f4b29e46be295b43e30aab7152b4ea0539a0...337bb4711689a4b22e4044afb4d88773583d48c6
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-darwin`

❌ → ✅ · 3 packages
- `awsebcli`
- `python314Packages.cement`
- `python315Packages.cement`
