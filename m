From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipes: init at 20180930
Date: Sun, 30 Sep 2018 05:58:10 +0000
Message-ID: <47551.c425696985@nixpkgs.nixlore.dev>
In-Reply-To: <47551@nixpkgs.nixlore.dev>
References: <47551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47551#issuecomment-425696985
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47551&attempt_id=6daf1d59-a8ee-4515-a450-3f5950686e04)

Attempted: snipes

Partial log (click to expand)
```
g++ -o snipes -Werror -Wall -Wextra -std=c++11 -I/nix/store/l2jri8yzrxrxf3v3wqf4bbr4xppczc7x-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/l2jri8yzrxrxf3v3wqf4bbr4xppczc7x-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/7fjrpl1ghlkkbbnr0dfnv5nmv1k98k99-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/l2jri8yzrxrxf3v3wqf4bbr4xppczc7x-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/7fjrpl1ghlkkbbnr0dfnv5nmv1k98k99-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -O3 Snipes.cpp sdl/console.cpp sdl/keyboard.cpp sdl/sound.cpp sdl/timer.cpp -L/nix/store/8fkp6cyvaam9ghw1c1l910xry7yipqv7-SDL2-2.0.8/lib -Wl,-rpath,/nix/store/8fkp6cyvaam9ghw1c1l910xry7yipqv7-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -lm -lSDL2_ttf
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j831n60hv0pc8m27y3pcx64kkhx28689-snipes-20171208
shrinking /nix/store/j831n60hv0pc8m27y3pcx64kkhx28689-snipes-20171208/bin/snipes
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j831n60hv0pc8m27y3pcx64kkhx28689-snipes-20171208/bin
patching script interpreter paths in /nix/store/j831n60hv0pc8m27y3pcx64kkhx28689-snipes-20171208
checking for references to /build in /nix/store/j831n60hv0pc8m27y3pcx64kkhx28689-snipes-20171208...
/nix/store/j831n60hv0pc8m27y3pcx64kkhx28689-snipes-20171208
```
