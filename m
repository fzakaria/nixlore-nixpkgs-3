From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: 12.2 -> 12.3
Date: Thu, 31 Dec 2026 17:35:40 +0000
Message-ID: <609776.c8261111799@nixpkgs.nixlore.dev>
In-Reply-To: <609776@nixpkgs.nixlore.dev>
References: <609776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609776#issuecomment-8261111799
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 54e1091c25299949eb0f41b423740f917d9bb92e → d5d096c704a2504c641f727af74554f5621f0220
```sh
npb -s x86_64-linux --base 54e1091c25299949eb0f41b423740f917d9bb92e --head 54e1091c25299949eb0f41b423740f917d9bb92e --patch 54e1091c25299949eb0f41b423740f917d9bb92e...d5d096c704a2504c641f727af74554f5621f0220
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 2 packages
- `python315Packages.yosys`
- `silice.tests.audio_sdcard_streamer`

🚫 → 🚫 · 6 packages
- `python315Packages.amaranth-boards`
- `python315Packages.amaranth-soc`
- `python315Packages.amaranth`
- `python315Packages.edalize`
- `python315Packages.luna-soc`
- `python315Packages.luna-usb`

✅ → ✅ · 23 packages (21 unique)
- `cynthion` = `python314Packages.cynthion`
- `fusesoc`
- `glasgow`
- `librelane`
- `mcy`
- `openroad`
- `python314Packages.amaranth-boards`
- `python314Packages.amaranth-soc`
- `python314Packages.amaranth`
- `python314Packages.edalize`
- `python314Packages.luna-soc`
- `python314Packages.luna-usb`
- `sby`
- `silice.tests.blinky`
- `silice.tests.bram_interface`
- `silice.tests.pipeline_sort`
- `silice`
- `sv-lang`
- `yosys-bluespec`
- `yosys-ghdl`
- `yosys` = `python314Packages.yosys`
