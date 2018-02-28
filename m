From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.8.1 -> 3.9.1
Date: Wed, 28 Feb 2018 17:40:20 +0000
Message-ID: <36038.c369319993@nixpkgs.nixlore.dev>
In-Reply-To: <36038@nixpkgs.nixlore.dev>
References: <36038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36038#issuecomment-369319993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36038&attempt_id=f9f71379-fa70-4ee7-b3db-3cd6984722f1)

Partial log (click to expand)
```
make[2]: *** [server/plugins/CMakeFiles/MulAddUGens.dir/build.make:63: server/plugins/CMakeFiles/MulAddUGens.dir/MulAddUGens.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1981: server/plugins/CMakeFiles/MulAddUGens.dir/all] Error 2
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
g++: error: unrecognized command line option '-mfpmath=sse'
g++: error: unrecognized command line option '-msse2'
make[2]: *** [server/plugins/CMakeFiles/OscUGens_supernova.dir/build.make:63: server/plugins/CMakeFiles/OscUGens_supernova.dir/OscUGens.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1796: server/plugins/CMakeFiles/OscUGens_supernova.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/72pqh503739dms42ffl62cw2c6w7s6lx-supercollider-3.9.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/72pqh503739dms42ffl62cw2c6w7s6lx-supercollider-3.9.1.drv' failed
```
