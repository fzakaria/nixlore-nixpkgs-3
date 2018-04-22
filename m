From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tox: libtoxcore and assorted tox client updates
Date: Sun, 22 Apr 2018 14:42:50 +0000
Message-ID: <39147.c383386425@nixpkgs.nixlore.dev>
In-Reply-To: <39147@nixpkgs.nixlore.dev>
References: <39147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39147#issuecomment-383386425
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39147&attempt_id=2e7f91e1-0d3e-40d6-967a-eeac840d9176)

Attempted: toxvpn, qtox, libtoxcore

The following builds were skipped because they don't evaluate on x86_64-darwin: utox, toxic, ratox

Partial log (click to expand)
```
/tmp/nix-build-qtox-1.15.0.drv-0/source/src/platform/camera/avfoundation.mm:24:9: fatal error: 'AVFoundation/AVFoundation.h' file not found
#import <AVFoundation/AVFoundation.h>
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/qtox_static.dir/build.make:3571: CMakeFiles/qtox_static.dir/src/platform/camera/avfoundation.mm.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:106: CMakeFiles/qtox_static.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/vp56fx6p4dxrcxl97lm0s7m6p380s1lm-qtox-1.15.0.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/vp56fx6p4dxrcxl97lm0s7m6p380s1lm-qtox-1.15.0.drv', '/nix/store/wscil2jz4glgf63icfcr1235lmscnlvv-toxvpn-2018-04-17.drv' failed
```
