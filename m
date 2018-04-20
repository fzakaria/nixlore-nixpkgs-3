From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: 3.9.2 -> 3.9.3
Date: Fri, 20 Apr 2018 05:54:16 +0000
Message-ID: <39187.c382986428@nixpkgs.nixlore.dev>
In-Reply-To: <39187@nixpkgs.nixlore.dev>
References: <39187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39187#issuecomment-382986428
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39187&attempt_id=26451b27-901d-4148-809f-a60c504eedc3)

Attempted: supercollider

Partial log (click to expand)
```
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:255: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/value_semantic.cpp.o] Error 1
g++: error: unrecognized command line option '-msse2'
g++: error: unrecognized command line option '-mfpmath=sse'
g++: error: unrecognized command line option '-msse2'
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:279: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/variables_map.cpp.o] Error 1
make[2]: *** [external_libraries/CMakeFiles/boost_program_options.dir/build.make:303: external_libraries/CMakeFiles/boost_program_options.dir/boost/libs/program_options/src/winmain.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1053: external_libraries/CMakeFiles/boost_program_options.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/zkv3pw6x4w9j48llk8yzfbn95vrb1z46-supercollider-3.9.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/zkv3pw6x4w9j48llk8yzfbn95vrb1z46-supercollider-3.9.3.drv' failed
```
