From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 17 Mar 2018 01:54:47 +0000
Message-ID: <37205.c373885936@nixpkgs.nixlore.dev>
In-Reply-To: <37205@nixpkgs.nixlore.dev>
References: <37205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37205#issuecomment-373885936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37205&attempt_id=c2c4f395-8677-46fc-85b6-96496bb3fa6a)

Attempted: keepassxc

Partial log (click to expand)
```
/tmp/nix-build-keepassxc-2.3.1.drv-0/source/src/core/MacPasteboard.h:21:10: fatal error: 'QMacPasteboardMime' file not found
#include <QMacPasteboardMime>
         ^~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:1359: src/CMakeFiles/keepassx_core.dir/gui/Clipboard.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:197: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/vlli7q4wfxb3hnfr9r12ff1jj5ddbs1b-keepassxc-2.3.1.drv' failed with exit code 2
error: build of '/nix/store/vlli7q4wfxb3hnfr9r12ff1jj5ddbs1b-keepassxc-2.3.1.drv' failed
```
