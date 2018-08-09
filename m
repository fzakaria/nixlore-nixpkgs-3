From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.5.11 -> 2.6.0
Date: Thu, 09 Aug 2018 00:00:33 +0000
Message-ID: <44779.c411592486@nixpkgs.nixlore.dev>
In-Reply-To: <44779@nixpkgs.nixlore.dev>
References: <44779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44779#issuecomment-411592486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44779&attempt_id=2531c61f-900f-4f58-a1d6-a5539100377f)

Attempted: freeciv

Partial log (click to expand)
```
  CCLD     freeciv-sdl
ld: library not found for -lvorbisfile
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1457: freeciv-sdl] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-freeciv-2.6.0.drv-0/freeciv-2.6.0/client'
make[1]: *** [Makefile:1623: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-freeciv-2.6.0.drv-0/freeciv-2.6.0/client'
make: *** [Makefile:776: all-recursive] Error 1
builder for '/nix/store/i2n2hh1321gq307jfrbzg6f4z5xcs38r-freeciv-2.6.0.drv' failed with exit code 2
error: build of '/nix/store/i2n2hh1321gq307jfrbzg6f4z5xcs38r-freeciv-2.6.0.drv' failed
```
