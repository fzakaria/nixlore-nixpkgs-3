From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: enable ssh agent sockets
Date: Sun, 04 Mar 2018 21:20:28 +0000
Message-ID: <36307.c370265116@nixpkgs.nixlore.dev>
In-Reply-To: <36307@nixpkgs.nixlore.dev>
References: <36307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36307#issuecomment-370265116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36307&attempt_id=61fca5e0-3994-4d14-a840-f2bd33f6e73c)

Partial log (click to expand)
```
#if __LLP64__
    ^
[ 34%] Building CXX object src/CMakeFiles/keepassx_core.dir/core/Translator.cpp.o
3 errors generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:519: src/CMakeFiles/keepassx_core.dir/core/ScreenLockListenerPrivate.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:197: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/cvvkpa96znwpjljf8pszvfqw8ar04cda-keepassxc-2.3.0.drv' failed with exit code 2
error: build of '/nix/store/cvvkpa96znwpjljf8pszvfqw8ar04cda-keepassxc-2.3.0.drv' failed
```
