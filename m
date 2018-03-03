From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.6.0 -> 1.7.1
Date: Sat, 03 Mar 2018 23:34:05 +0000
Message-ID: <36237.c370188477@nixpkgs.nixlore.dev>
In-Reply-To: <36237@nixpkgs.nixlore.dev>
References: <36237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36237#issuecomment-370188477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36237&attempt_id=4db494d8-b2cd-45e0-b601-a8e01b249162)

Partial log (click to expand)
```
CC libretro-common/audio/audio_mix.c
frontend/drivers/platform_darwin.m:35:10: fatal error: 'Foundation/NSPathUtilities.h' file not found
#include <Foundation/NSPathUtilities.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:181: obj-unix/release/frontend/drivers/platform_darwin.o] Error 1
make: *** Waiting for unfinished jobs....
builder for '/nix/store/820d23v1alllbnhmsnhzbfmaasxb5vhw-retroarch-bare-1.7.1.drv' failed with exit code 2
cannot build derivation '/nix/store/sm80npbd2wwbn7anhvqkiac44f8hww6y-retroarch-1.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sm80npbd2wwbn7anhvqkiac44f8hww6y-retroarch-1.7.1.drv' failed
```
