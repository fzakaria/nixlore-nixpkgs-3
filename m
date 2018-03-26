From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.9.1 -> 3.9.2
Date: Mon, 26 Mar 2018 05:41:44 +0000
Message-ID: <37844.c376052282@nixpkgs.nixlore.dev>
In-Reply-To: <37844@nixpkgs.nixlore.dev>
References: <37844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37844#issuecomment-376052282
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37844&attempt_id=9798e8de-5e35-4f4e-b211-61e1f5d25891)

Attempted: supercollider

Partial log (click to expand)
```
g++: error: unrecognized command line option '-mfpmath=sse'
g++: error: unrecognized command line option '-msse2'
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:279: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/variables_map.cpp.o] Error 1
g++: error: unrecognized command line option '-mfpmath=sse'
g++: error: unrecognized command line option '-msse2'
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:303: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/winmain.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1053: external_libraries/CMakeFiles/boost_program_options.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/paz6vhnm16jy5ivnk4bxizq1727zcqzk-supercollider-3.9.2.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/paz6vhnm16jy5ivnk4bxizq1727zcqzk-supercollider-3.9.2.drv' failed
```
