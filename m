From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphinEmuMaster: 2018-07-22 -> 2018-08-17
Date: Sat, 18 Aug 2018 18:35:47 +0000
Message-ID: <45197.c414078059@nixpkgs.nixlore.dev>
In-Reply-To: <45197@nixpkgs.nixlore.dev>
References: <45197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45197#issuecomment-414078059
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45197&attempt_id=eb54acbc-e05c-4b42-b0ba-dfd743933808)

Attempted: dolphinEmuMaster

Partial log (click to expand)
```
                                  ^
/tmp/nix-build-dolphin-emu-2018-08-17.drv-0/source/Externals/lzo/lzoconf.h:146:33: note: 'lzo_uint32' declared here
     typedef unsigned int       lzo_uint32;
                                ^
2 errors generated.
make[2]: *** [Source/Core/Core/CMakeFiles/core.dir/build.make:245: Source/Core/Core/CMakeFiles/core.dir/NetPlayServer.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:906: Source/Core/Core/CMakeFiles/core.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/2jh3llpj1vyg6g5a7qbj9gnk6jyfxi3h-dolphin-emu-2018-08-17.drv' failed with exit code 2
error: build of '/nix/store/2jh3llpj1vyg6g5a7qbj9gnk6jyfxi3h-dolphin-emu-2018-08-17.drv' failed
```
