From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libsysstat: 0.4.0 -> 0.4.1
Date: Sun, 24 Jun 2018 04:52:26 +0000
Message-ID: <42486.c399729161@nixpkgs.nixlore.dev>
In-Reply-To: <42486@nixpkgs.nixlore.dev>
References: <42486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42486#issuecomment-399729161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42486&attempt_id=3b6d04ab-d6f1-44c8-a130-a8e9937ad206)

Attempted: lxqt.libsysstat

Partial log (click to expand)
```
[ 75%] Building CXX object CMakeFiles/sysstat-qt5.dir/netstat.cpp.o
[ 87%] Building CXX object CMakeFiles/sysstat-qt5.dir/sysstat-qt5_autogen/mocs_compilation.cpp.o
[100%] Linking CXX shared library libsysstat-qt5.dylib
ld: unknown option: --no-undefined
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [CMakeFiles/sysstat-qt5.dir/build.make:160: libsysstat-qt5.0.4.1.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/sysstat-qt5.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/iwj7sfcyvs5hr6w6zfphjp6sy9g659fl-libsysstat-0.4.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/iwj7sfcyvs5hr6w6zfphjp6sy9g659fl-libsysstat-0.4.1.drv' failed
```
