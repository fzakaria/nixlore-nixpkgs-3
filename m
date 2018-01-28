From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: Fix build on non x86_64 platforms
Date: Sun, 28 Jan 2018 03:58:26 +0000
Message-ID: <34316.r92042660@nixpkgs.nixlore.dev>
In-Reply-To: <34316@nixpkgs.nixlore.dev>
References: <34316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34316#pullrequestreview-92042660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
     AudioProcessorEditor *editor = getActiveEditor();
                                                    ^
make[3]: *** [Dexed.lv2/Dexed.make:123: intermediate/Release/PluginProcessor.o] Error 1
make[2]: *** [Makefile:22: Dexed.lv2/Dexed] Error 2
make[2]: Leaving directory '/build/source/ports/dexed/LV2'
make[1]: *** [Makefile:24: lv2] Error 2
make[1]: Leaving directory '/build/source/ports'
make: *** [Makefile:102: lv2] Error 2
builder for '/nix/store/ydh9zvyn7fpd0z0avxnkd0iaxjxfpxci-distrho-ports-unstable-2018-01-01.drv' failed with exit code 2
error: build of '/nix/store/ydh9zvyn7fpd0z0avxnkd0iaxjxfpxci-distrho-ports-unstable-2018-01-01.drv' failed
```
Full log: https://logs.nix.gsc.io/?key=nixos/nixpkgs.34316
