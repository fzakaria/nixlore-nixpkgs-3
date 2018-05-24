From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.libqtxdg: 3.1.0 -> 3.2.0
Date: Thu, 24 May 2018 22:18:57 +0000
Message-ID: <41059.c391883598@nixpkgs.nixlore.dev>
In-Reply-To: <41059@nixpkgs.nixlore.dev>
References: <41059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41059#issuecomment-391883598
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41059&attempt_id=96544d7f-e58f-4667-a92b-3bd010c70c3b)

Attempted: lxqt.libqtxdg

Partial log (click to expand)
```
[ 12%] Building CXX object xdgiconloader/CMakeFiles/Qt5XdgIconLoader.dir/xdgiconloader.cpp.o
[ 12%] Building CXX object xdgiconloader/CMakeFiles/Qt5XdgIconLoader.dir/Qt5XdgIconLoader_autogen/mocs_compilation.cpp.o
[ 16%] Linking CXX shared library libQt5XdgIconLoader.dylib
ld: unknown option: --no-undefined
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [xdgiconloader/CMakeFiles/Qt5XdgIconLoader.dir/build.make:127: xdgiconloader/libQt5XdgIconLoader.3.2.0.dylib] Error 1
make[1]: *** [CMakeFiles/Makefile2:89: xdgiconloader/CMakeFiles/Qt5XdgIconLoader.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/rpfna077m3v7mvy94kxhq4q6mayz4v43-libqtxdg-3.2.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/rpfna077m3v7mvy94kxhq4q6mayz4v43-libqtxdg-3.2.0.drv' failed
```
