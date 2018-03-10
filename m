From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.3.0 -> 2.3.1
Date: Sat, 10 Mar 2018 11:38:57 +0000
Message-ID: <36745.c372023402@nixpkgs.nixlore.dev>
In-Reply-To: <36745@nixpkgs.nixlore.dev>
References: <36745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36745#issuecomment-372023402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36745&attempt_id=bc150ad3-a352-4c26-bb90-d82cdac918d2)

Partial log (click to expand)
```
In file included from /tmp/nix-build-keepassxc-2.3.1.drv-0/source/src/gui/Clipboard.h:23:
/tmp/nix-build-keepassxc-2.3.1.drv-0/source/src/core/MacPasteboard.h:21:10: fatal error: 'QMacPasteboardMime' file not found
#include <QMacPasteboardMime>
         ^~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [src/CMakeFiles/keepassx_core.dir/build.make:1359: src/CMakeFiles/keepassx_core.dir/gui/Clipboard.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:197: src/CMakeFiles/keepassx_core.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/323nwfa05w62hpwx6aqxw361lbzm0cx9-keepassxc-2.3.1.drv' failed with exit code 2
error: build of '/nix/store/323nwfa05w62hpwx6aqxw361lbzm0cx9-keepassxc-2.3.1.drv' failed
```
