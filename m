From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.0 -> 0.8.5
Date: Fri, 05 Jan 2018 23:10:45 +0000
Message-ID: <33490.r87048051@nixpkgs.nixlore.dev>
In-Reply-To: <33490@nixpkgs.nixlore.dev>
References: <33490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33490#pullrequestreview-87048051
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
LV2 Version: 2058 0
gcc  -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -Wall -fPIC -DVERSION="\"0.8.5\"" -DHAVE_LV2_1_8 -DHAVE_MEMSTREAM -c -o overdrive.o overdrive.c
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-mfpmath=sse'
make[1]: *** [Makefile:51: overdrive.o] Error 1
make[1]: Leaving directory '/build/setBfree-0.8.5/b_overdrive'
make: *** [Makefile:26: b_overdrive] Error 2
builder for '/nix/store/x1r4giszjnr1naw9xy9caghsw871aabh-setbfree-0.8.5.drv' failed with exit code 2
error: build of '/nix/store/x1r4giszjnr1naw9xy9caghsw871aabh-setbfree-0.8.5.drv' failed
```
