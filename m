From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects: 4.2.8 -> 4.3.1
Date: Thu, 30 Aug 2018 19:27:46 +0000
Message-ID: <45804.c417438944@nixpkgs.nixlore.dev>
In-Reply-To: <45804@nixpkgs.nixlore.dev>
References: <45804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45804#issuecomment-417438944
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45804&attempt_id=db87623e-763f-48b4-96ce-fcfa65e3755d)

Attempted: pulseeffects

Partial log (click to expand)
```
make[1]: Entering directory '/build/zam-plugins-a3321af/dpf/dgl'
g++ src/Application.cpp -Wall -Wextra -pipe -MD -MP -fPIC -DPIC -DNDEBUG -O2 -mtune=generic -msse -msse2 -fdata-sections -ffunction-sections -fvisibility=hidden -std=c++11 -fvisibility-inlines-hidden  -I/nix/store/vwd59ax1189g5fadqr88xdmv75qm2jw2-libX11-1.6.6-dev/include -I/nix/store/997bc11ghlhdkhchzx9pi0xly3rnbn15-xproto-7.0.31/include -I/nix/store/g32swrrkwpxvmf73a7s8nci97l533cr8-kbproto-1.0.7/include -I/nix/store/b8dmxd9k362dqjyz032im6vfphcg8sxq-mesa-noglu-18.1.5-dev/include -I. -Isrc -Wno-type-limits -fpermissive -c -o src/Application.cpp.o
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-msse2'
make[1]: *** [Makefile:66: src/Application.cpp.o] Error 1
make[1]: Leaving directory '/build/zam-plugins-a3321af/dpf/dgl'
make: *** [Makefile:18: libs] Error 2
builder for '/nix/store/zv7drvy4hlmbcgpa2sq9qkf0r625381m-zam-plugins-3.10.drv' failed with exit code 2
cannot build derivation '/nix/store/2szlk992p8xpjy4ilxhvw7xxz21gw6f3-pulseeffects-4.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2szlk992p8xpjy4ilxhvw7xxz21gw6f3-pulseeffects-4.3.1.drv' failed
```
