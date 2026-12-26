From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_{4,6,7,8,9,}{,-headless,-full}: fix compat with vulkan-headers 1.4.370
Date: Sat, 26 Dec 2026 05:03:23 +0000
Message-ID: <607467.c8085120750@nixpkgs.nixlore.dev>
In-Reply-To: <607467@nixpkgs.nixlore.dev>
References: <607467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607467#issuecomment-8085120750
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226050323._rvRGeG8_5EooFcmikcbV1ne7QoZFPmCfmMWR3oA0hM@z>

## [`npb`](https://github.com/samestep/npb/tree/v1.3.1) · 2e3d77c2496c65d81aafbd2690a41c1da2ad66f4 → b3d35aeeae699656fe0b38f0129f09e24c66cbe2
```sh
npb -p ffmpeg_4-headless -p ffmpeg_6-headless -p ffmpeg_7-headless -p ffmpeg_8-headless -p ffmpeg_9-headless -p ffmpeg-headless -s x86_64-linux -s aarch64-linux --base 2e3d77c24962
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `ffmpeg_4-headless.tests.pkg-config`
- `ffmpeg_4-headless`

🚫 → ✅ · 5 packages (4 unique)
- `ffmpeg-headless.tests.pkg-config` = `ffmpeg_9-headless.tests.pkg-config`
- `ffmpeg_6-headless.tests.pkg-config`
- `ffmpeg_7-headless.tests.pkg-config`
- `ffmpeg_8-headless.tests.pkg-config`

❌ → ✅ · 5 packages (4 unique)
- `ffmpeg-headless` = `ffmpeg_9-headless`
- `ffmpeg_6-headless`
- `ffmpeg_7-headless`
- `ffmpeg_8-headless`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `ffmpeg_4-headless.tests.pkg-config`
- `ffmpeg_4-headless`

🚫 → ✅ · 5 packages (4 unique)
- `ffmpeg-headless.tests.pkg-config` = `ffmpeg_9-headless.tests.pkg-config`
- `ffmpeg_6-headless.tests.pkg-config`
- `ffmpeg_7-headless.tests.pkg-config`
- `ffmpeg_8-headless.tests.pkg-config`

❌ → ✅ · 5 packages (4 unique)
- `ffmpeg-headless` = `ffmpeg_9-headless`
- `ffmpeg_6-headless`
- `ffmpeg_7-headless`
- `ffmpeg_8-headless`
