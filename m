From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipes: init at 20180930
Date: Mon, 01 Oct 2018 02:26:13 +0000
Message-ID: <47551.c425774018@nixpkgs.nixlore.dev>
In-Reply-To: <47551@nixpkgs.nixlore.dev>
References: <47551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47551#issuecomment-425774018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47551&attempt_id=fc537ae9-9ad0-450d-bcb7-fcfff54cb4eb)

Attempted: snipes

Partial log (click to expand)
```
g++ -o snipes -Wall -Wextra -std=c++11 -I/nix/store/l2jri8yzrxrxf3v3wqf4bbr4xppczc7x-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/l2jri8yzrxrxf3v3wqf4bbr4xppczc7x-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/7fjrpl1ghlkkbbnr0dfnv5nmv1k98k99-SDL2_ttf-2.0.14/include/SDL2 -I/nix/store/l2jri8yzrxrxf3v3wqf4bbr4xppczc7x-SDL2-2.0.8-dev/include/SDL2 -I/nix/store/7fjrpl1ghlkkbbnr0dfnv5nmv1k98k99-SDL2_ttf-2.0.14/include/SDL2 -D_REENTRANT -O3 Snipes.cpp sdl/console.cpp sdl/keyboard.cpp sdl/sound.cpp sdl/timer.cpp -L/nix/store/8fkp6cyvaam9ghw1c1l910xry7yipqv7-SDL2-2.0.8/lib -Wl,-rpath,/nix/store/8fkp6cyvaam9ghw1c1l910xry7yipqv7-SDL2-2.0.8/lib -Wl,--enable-new-dtags -lSDL2 -lm -lSDL2_ttf
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pivvmf7603ka4cfw34f9sf0zzdsryprp-snipes-20180930
shrinking /nix/store/pivvmf7603ka4cfw34f9sf0zzdsryprp-snipes-20180930/bin/snipes
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pivvmf7603ka4cfw34f9sf0zzdsryprp-snipes-20180930/bin
patching script interpreter paths in /nix/store/pivvmf7603ka4cfw34f9sf0zzdsryprp-snipes-20180930
checking for references to /build in /nix/store/pivvmf7603ka4cfw34f9sf0zzdsryprp-snipes-20180930...
/nix/store/pivvmf7603ka4cfw34f9sf0zzdsryprp-snipes-20180930
```
