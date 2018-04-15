From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yquake2: init at 7.20
Date: Sun, 15 Apr 2018 23:58:43 +0000
Message-ID: <38864.c381448449@nixpkgs.nixlore.dev>
In-Reply-To: <38864@nixpkgs.nixlore.dev>
References: <38864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38864#issuecomment-381448449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38864&attempt_id=e9f59823-8e48-4705-a75f-5ac8cb543ae3)

Attempted: yquake2

The following builds were skipped because they don't evaluate on x86_64-darwin: yquake2-ctf, yquake2-ground-zero, yquake2-the-reckoning, yquake2-all-games

Partial log (click to expand)
```
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
[ 68%] Building C object CMakeFiles/game.dir/src/game/player/weapon.c.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
[ 68%] Building C object CMakeFiles/game.dir/src/game/savegame/savegame.c.o
clang-5.0: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
[ 69%] Linking C shared module release/baseq2/game.dylib
[ 69%] Built target game
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/rj4dm6cqvb71f58h73yw1mdz7qabfxfv-yquake2-7.20.drv' failed with exit code 2
error: build of '/nix/store/rj4dm6cqvb71f58h73yw1mdz7qabfxfv-yquake2-7.20.drv' failed
```
