From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.12.0 -> 3.12.1
Date: Sat, 10 Nov 2018 06:37:35 +0000
Message-ID: <50131.c437562662@nixpkgs.nixlore.dev>
In-Reply-To: <50131@nixpkgs.nixlore.dev>
References: <50131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50131#issuecomment-437562662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50131&attempt_id=6548e3d2-23f6-46dc-b3f9-28934e41e7e5)

Attempted: facter

Partial log (click to expand)
```
         return result;
                ^~~~~~
cc1plus: all warnings being treated as errors
make[2]: *** [lib/CMakeFiles/libprojectsrc.dir/build.make:284: lib/CMakeFiles/libprojectsrc.dir/src/sources/cpuid_source.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:164: lib/CMakeFiles/libprojectsrc.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/qh1japncs6s4jf5h2rpk92avbif0sjmk-libwhereami-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/naqsvc0sg6vdvpynf9lx2snjngap0zfp-facter-3.12.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/naqsvc0sg6vdvpynf9lx2snjngap0zfp-facter-3.12.1.drv' failed
```
