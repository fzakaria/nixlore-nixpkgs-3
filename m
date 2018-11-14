From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmsh: 4.0.2 -> 4.0.4
Date: Wed, 14 Nov 2018 10:59:52 +0000
Message-ID: <50101.c438623176@nixpkgs.nixlore.dev>
In-Reply-To: <50101@nixpkgs.nixlore.dev>
References: <50101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50101#issuecomment-438623176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50101&attempt_id=2842b542-8db4-4473-aa8d-90864e1e9a85)

Attempted: gmsh

Partial log (click to expand)
```
/build/gmsh-4.0.4-source/contrib/hxt/hxt_linear_system_lu.c:113:10: fatal error: immintrin.h: No such file or directory
 #include <immintrin.h>
          ^~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/gmsh.dir/build.make:9371: CMakeFiles/gmsh.dir/contrib/hxt/hxt_linear_system_lu.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:777: CMakeFiles/gmsh.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/048c42nxdv29nyg41kbfz74rjgg4a90p-gmsh-4.0.4.drv' failed with exit code 2
error: build of '/nix/store/048c42nxdv29nyg41kbfz74rjgg4a90p-gmsh-4.0.4.drv' failed
```
