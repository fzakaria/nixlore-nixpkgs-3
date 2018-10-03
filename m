From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brogue: 1.7.4 -> 1.7.5
Date: Wed, 03 Oct 2018 23:10:13 +0000
Message-ID: <47830.c426833224@nixpkgs.nixlore.dev>
In-Reply-To: <47830@nixpkgs.nixlore.dev>
References: <47830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47830#issuecomment-426833224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47830&attempt_id=7e1fd44f-6036-413f-aae0-fc77f693d427)

Attempted: brogue

Partial log (click to expand)
```
gcc -O2 -march=i586 -o bin/brogue src/brogue/Architect.o src/brogue/Combat.o src/brogue/Dijkstra.o src/brogue/Globals.o src/brogue/IO.o src/brogue/Items.o src/brogue/Light.o src/brogue/Monsters.o src/brogue/Buttons.o src/brogue/Movement.o src/brogue/Recordings.o src/brogue/RogueMain.o src/brogue/Random.o src/brogue/MainMenu.o src/brogue/Grid.o src/brogue/Time.o src/brogue/PowerTables.o src/brogue/Sqrt.o src/platform/main.o src/platform/platformdependent.o src/platform/curses-platform.o src/platform/tcod-platform.o src/platform/term.o -L. -L/nix/store/w8ql441mmrmv7b2h7ygmdclj90sn52cz-libtcod-1.5.1 `/nix/store/mxb44g4l4qhwkx4syrjgfygw388jf8q7-SDL-1.2.15-dev/bin/sdl-config --cflags` `/nix/store/mxb44g4l4qhwkx4syrjgfygw388jf8q7-SDL-1.2.15-dev/bin/sdl-config --libs` -ltcod -Wl,-rpath,. -lncurses -lm -Wl,-rpath,.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q764k00389k1nr07amyfllnxy8a8kwj2-brogue-1.7.5
shrinking /nix/store/q764k00389k1nr07amyfllnxy8a8kwj2-brogue-1.7.5/bin/brogue
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q764k00389k1nr07amyfllnxy8a8kwj2-brogue-1.7.5/bin
patching script interpreter paths in /nix/store/q764k00389k1nr07amyfllnxy8a8kwj2-brogue-1.7.5
checking for references to /build in /nix/store/q764k00389k1nr07amyfllnxy8a8kwj2-brogue-1.7.5...
/nix/store/q764k00389k1nr07amyfllnxy8a8kwj2-brogue-1.7.5
```
