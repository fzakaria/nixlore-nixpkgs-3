From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.1.1 -> 0.2.0
Date: Mon, 19 Mar 2018 19:56:42 +0000
Message-ID: <37352.c374349719@nixpkgs.nixlore.dev>
In-Reply-To: <37352@nixpkgs.nixlore.dev>
References: <37352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37352#issuecomment-374349719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37352&attempt_id=95d548bd-9854-437d-a2d3-02449dc80bc4)

Attempted: zig

Partial log (click to expand)
```
[ 99%] Building CXX object CMakeFiles/zig.dir/src/errmsg.cpp.o
[ 99%] Building CXX object CMakeFiles/zig.dir/src/translate_c.cpp.o
[100%] Linking CXX executable zig
/nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/ld: cannot find -lxml2
collect2: error: ld returned 1 exit status
make[2]: *** [CMakeFiles/zig.dir/build.make:887: zig] Error 1
make[1]: *** [CMakeFiles/Makefile2:74: CMakeFiles/zig.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/kf48bxi18gazjs42iavs8lf2nb509smc-zig-0.2.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/kf48bxi18gazjs42iavs8lf2nb509smc-zig-0.2.0.drv' failed
```
