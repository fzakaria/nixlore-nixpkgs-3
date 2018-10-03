From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.5 -> 4.3.7
Date: Wed, 03 Oct 2018 11:49:29 +0000
Message-ID: <47738.c426607799@nixpkgs.nixlore.dev>
In-Reply-To: <47738@nixpkgs.nixlore.dev>
References: <47738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47738#issuecomment-426607799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47738&attempt_id=bcd5559f-02cf-4aac-b284-728c28da0ad7)

Attempted: pulseeffects

Partial log (click to expand)
```
make[1]: Entering directory '/build/zam-plugins-a3321af/dpf/dgl'
g++ src/Application.cpp -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c++11 -fvisibility-inlines-hidden  -I/nix/store/57l5820adcc6lan9b0h6ps3pqlx1smrw-libX11-1.6.6-dev/include -I/nix/store/60ahfhqgja3p18nckrmc5axsqd254f23-xproto-7.0.31/include -I/nix/store/m58vc415as0451xzga7pvz0hywii0ig2-kbproto-1.0.7/include -I/nix/store/hkqrzx815cmcbzrh0l12ir495hpiplvh-mesa-noglu-18.2.1-dev/include -I. -Isrc -Wno-type-limits -fpermissive -c -o src/Application.cpp.o
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:66: src/Application.cpp.o] Error 1
make[1]: Leaving directory '/build/zam-plugins-a3321af/dpf/dgl'
make: *** [Makefile:18: libs] Error 2
builder for '/nix/store/x139svniac04p73p07zkkyd8ai8llxdg-zam-plugins-3.10.drv' failed with exit code 2
cannot build derivation '/nix/store/z6mi7wn0g22s03madyvi1lbicxpf4x3h-pulseeffects-4.3.7.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z6mi7wn0g22s03madyvi1lbicxpf4x3h-pulseeffects-4.3.7.drv' failed
```
