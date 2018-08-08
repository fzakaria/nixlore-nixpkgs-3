From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.5 -> 0.8.7
Date: Wed, 08 Aug 2018 09:13:36 +0000
Message-ID: <44691.c411341076@nixpkgs.nixlore.dev>
In-Reply-To: <44691@nixpkgs.nixlore.dev>
References: <44691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44691#issuecomment-411341076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44691&attempt_id=2a09a50b-65f9-44ca-80b4-e790e2607023)

Attempted: setbfree

Partial log (click to expand)
```
LV2 Version: 2062 0
gcc  -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -Wall -fPIC -DVERSION="\"0.8.7\"" -DHAVE_LV2_1_8 -DHAVE_MEMSTREAM -fvisibility=hidden -c -o overdrive.o overdrive.c
gcc: error: unrecognized command line option '-msse'; did you mean '-fdse'?
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-mfpmath=sse'
make[1]: *** [Makefile:51: overdrive.o] Error 1
make[1]: Leaving directory '/build/setBfree-0.8.7/b_overdrive'
make: *** [Makefile:26: b_overdrive] Error 2
builder for '/nix/store/d1nxa89xm9q5aqwhg20yf50qaaj1h13c-setbfree-0.8.7.drv' failed with exit code 2
error: build of '/nix/store/d1nxa89xm9q5aqwhg20yf50qaaj1h13c-setbfree-0.8.7.drv' failed
```
