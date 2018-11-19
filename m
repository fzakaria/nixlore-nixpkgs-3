From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.9 -> 4.4.0
Date: Mon, 19 Nov 2018 01:31:30 +0000
Message-ID: <50654.c439746171@nixpkgs.nixlore.dev>
In-Reply-To: <50654@nixpkgs.nixlore.dev>
References: <50654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50654#issuecomment-439746171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50654&attempt_id=e54f7767-4b9c-4910-ae23-27d44f6abff0)

Attempted: pulseeffects

Partial log (click to expand)
```
make[1]: Entering directory '/build/zam-plugins-a3321af/dpf/dgl'
g++ src/Application.cpp -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c++11 -fvisibility-inlines-hidden  -I/nix/store/5bajvphlym932blmj8n6l0d5rkvp8ya3-libX11-1.6.6-dev/include -I/nix/store/wwxbr47wd66jm4h73s48fwzs5szr3sqf-xproto-7.0.31/include -I/nix/store/j6agwvfyjqjw4s108cl3yh84bzl93klj-kbproto-1.0.7/include -I/nix/store/6bfi1znjs6j5llsf42hbbr4w7va4cdcs-mesa-noglu-18.2.2-dev/include -I. -Isrc -Wno-type-limits -fpermissive -c -o src/Application.cpp.o
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:66: src/Application.cpp.o] Error 1
make[1]: Leaving directory '/build/zam-plugins-a3321af/dpf/dgl'
make: *** [Makefile:18: libs] Error 2
builder for '/nix/store/ll7l8qqxswbi89m9i5l2fk0rck6a6jmi-zam-plugins-3.10.drv' failed with exit code 2
cannot build derivation '/nix/store/hh0431s93gk0ds330vnsff4fap3kfvf2-pulseeffects-4.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hh0431s93gk0ds330vnsff4fap3kfvf2-pulseeffects-4.4.0.drv' failed
```
