From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphinEmuMaster: 2018-07-02 -> 2018-07-22
Date: Mon, 30 Jul 2018 14:27:49 +0000
Message-ID: <44072.c408882824@nixpkgs.nixlore.dev>
In-Reply-To: <44072@nixpkgs.nixlore.dev>
References: <44072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44072#issuecomment-408882824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44072&attempt_id=e9ac93e6-a09b-4b0c-88ae-c4501e7e2035)

Attempted: dolphinEmuMaster

Partial log (click to expand)
```
                                  ^
/tmp/nix-build-dolphin-emu-2018-07-22.drv-0/source/Externals/lzo/lzoconf.h:146:33: note: 'lzo_uint32' declared here
     typedef unsigned int       lzo_uint32;
                                ^
2 errors generated.
make[2]: *** [Source/Core/Core/CMakeFiles/core.dir/build.make:245: Source/Core/Core/CMakeFiles/core.dir/NetPlayServer.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:906: Source/Core/Core/CMakeFiles/core.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/q97z4pgic8155bdwimplfa179iza1bnw-dolphin-emu-2018-07-22.drv' failed with exit code 2
error: build of '/nix/store/q97z4pgic8155bdwimplfa179iza1bnw-dolphin-emu-2018-07-22.drv' failed
```
