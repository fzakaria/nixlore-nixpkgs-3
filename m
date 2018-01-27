From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho: Fix build on non x86_64 platforms
Date: Sat, 27 Jan 2018 04:21:27 +0000
Message-ID: <34316.r92016582@nixpkgs.nixlore.dev>
In-Reply-To: <34316@nixpkgs.nixlore.dev>
References: <34316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34316#pullrequestreview-92016582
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
make[2]: Leaving directory '/build/DISTRHO-Ports-e11e2b2/ports/dexed/LV2'
make[1]: *** [Makefile:24: lv2] Error 2
make[1]: Leaving directory '/build/DISTRHO-Ports-e11e2b2/ports'
make: *** [Makefile:102: lv2] Error 2
builder for '/nix/store/jvx6kg46dpfa1mj33w8ny23v7dvifjcm-distrho-ports-unstable-2017-10-10.drv' failed with exit code 2
error: build of '/nix/store/jvx6kg46dpfa1mj33w8ny23v7dvifjcm-distrho-ports-unstable-2017-10-10.drv' failed
```
