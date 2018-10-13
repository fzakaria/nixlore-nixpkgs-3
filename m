From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: 3.0.1 -> 3.1.0
Date: Sat, 13 Oct 2018 14:29:15 +0000
Message-ID: <48314.c429546650@nixpkgs.nixlore.dev>
In-Reply-To: <48314@nixpkgs.nixlore.dev>
References: <48314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48314#issuecomment-429546650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48314&attempt_id=fce4ce12-79ff-470a-abdd-7aab52503dbe)

Attempted: sonic-pi

Partial log (click to expand)
```
g++: error: unrecognized command line option '-msse'; did you mean '-fdse'?
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:180: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/variables_map.cpp.o] Error 1
g++: error: unrecognized command line option '-mfpmath=sse'
g++: error: unrecognized command line option '-msse2'
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:193: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/winmain.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1058: external_libraries/CMakeFiles/boost_program_options.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/vqgydq67da9wvwy7hnblv6crlv8478y8-supercollider-3.9.3.drv' failed with exit code 2
cannot build derivation '/nix/store/77fj6p7sdmz11b1qm78dy410sm1p0pg5-sonic-pi-3.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/77fj6p7sdmz11b1qm78dy410sm1p0pg5-sonic-pi-3.1.0.drv' failed
```
