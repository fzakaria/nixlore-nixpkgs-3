From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel config: Enable MEDIA_CONTROLLER
Date: Tue, 21 Nov 2017 13:31:13 +0000
Message-ID: <31881.r78110128@nixpkgs.nixlore.dev>
In-Reply-To: <31881@nixpkgs.nixlore.dev>
References: <31881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31881#pullrequestreview-78110128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
  ^~~~~
cc1: some warnings being treated as errors
make[4]: *** [/tmp/nix-build-linux-4.9.59-1.20171029.drv-0/source/scripts/Makefile.build:300: drivers/video/fbdev/rpisense-fb.o] Error 1
make[3]: *** [/tmp/nix-build-linux-4.9.59-1.20171029.drv-0/source/scripts/Makefile.build:544: drivers/video/fbdev] Error 2
make[2]: *** [/tmp/nix-build-linux-4.9.59-1.20171029.drv-0/source/scripts/Makefile.build:544: drivers/video] Error 2
make[1]: *** [/tmp/nix-build-linux-4.9.59-1.20171029.drv-0/source/Makefile:991: drivers] Error 2
make[1]: Leaving directory '/tmp/nix-build-linux-4.9.59-1.20171029.drv-0/build'
make: *** [Makefile:150: sub-make] Error 2
builder for ‘/nix/store/4xi8b21q16nbajc9x1jxd8278bp2ibn1-linux-4.9.59-1.20171029.drv’ failed with exit code 2
error: build of ‘/nix/store/4xi8b21q16nbajc9x1jxd8278bp2ibn1-linux-4.9.59-1.20171029.drv’ failed
```
