From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.3.4 -> 4.3.5
Date: Thu, 20 Sep 2018 13:34:59 +0000
Message-ID: <46976.c423185139@nixpkgs.nixlore.dev>
In-Reply-To: <46976@nixpkgs.nixlore.dev>
References: <46976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46976#issuecomment-423185139
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46976&attempt_id=d5a143a5-3815-46f4-a2f6-3464314f961a)

Attempted: pulseeffects

Partial log (click to expand)
```
make[1]: Entering directory '/build/zam-plugins-a3321af/dpf/dgl'
g++ src/Application.cpp -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c++11 -fvisibility-inlines-hidden  -I/nix/store/vwd59ax1189g5fadqr88xdmv75qm2jw2-libX11-1.6.6-dev/include -I/nix/store/997bc11ghlhdkhchzx9pi0xly3rnbn15-xproto-7.0.31/include -I/nix/store/g32swrrkwpxvmf73a7s8nci97l533cr8-kbproto-1.0.7/include -I/nix/store/pr4n3pbbfajc41cjv9v9qr4y3zvgybh3-mesa-noglu-18.1.7-dev/include -I. -Isrc -Wno-type-limits -fpermissive -c -o src/Application.cpp.o
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:66: src/Application.cpp.o] Error 1
make[1]: Leaving directory '/build/zam-plugins-a3321af/dpf/dgl'
make: *** [Makefile:18: libs] Error 2
builder for '/nix/store/1359ill7mngnik5p9crjwn5f9wxygd6j-zam-plugins-3.10.drv' failed with exit code 2
cannot build derivation '/nix/store/p4kqzndpqfs9hnkyk6x8fy0jxjmyp1a1-pulseeffects-4.3.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p4kqzndpqfs9hnkyk6x8fy0jxjmyp1a1-pulseeffects-4.3.5.drv' failed
```
