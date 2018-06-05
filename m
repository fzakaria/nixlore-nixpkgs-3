From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.4.3 -> 2.4.4
Date: Tue, 05 Jun 2018 22:31:13 +0000
Message-ID: <41506.c394881329@nixpkgs.nixlore.dev>
In-Reply-To: <41506@nixpkgs.nixlore.dev>
References: <41506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41506#issuecomment-394881329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41506&attempt_id=e4721be1-7992-40aa-9b0f-be9f1246fe8b)

Attempted: xmr-stak

Partial log (click to expand)
```
build flags: -j96 -l96 SHELL=/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash
Scanning dependencies of target xmr-stak-c
[  3%] Building C object CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_blake256.c.o
gcc: error: unrecognized command line option '-msse2'
gcc: error: unrecognized command line option '-maes'
make[2]: *** [CMakeFiles/xmr-stak-c.dir/build.make:63: CMakeFiles/xmr-stak-c.dir/xmrstak/backend/cpu/crypto/c_blake256.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/xmr-stak-c.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/y6ha2i8x0gdl6gamjyiyskyk88v8wisb-xmr-stak-2.4.4.drv' failed with exit code 2
error: build of '/nix/store/y6ha2i8x0gdl6gamjyiyskyk88v8wisb-xmr-stak-2.4.4.drv' failed
```
