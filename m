From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.16.1 -> 1.16.3
Date: Thu, 06 Sep 2018 21:08:36 +0000
Message-ID: <46204.c419241916@nixpkgs.nixlore.dev>
In-Reply-To: <46204@nixpkgs.nixlore.dev>
References: <46204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46204#issuecomment-419241916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46204&attempt_id=76bb775b-c8d1-449b-8a18-47eeea281d18)

Attempted: qtox

Partial log (click to expand)
```
[ 72%] Building CXX object CMakeFiles/qtox_static.dir/src/platform/camera/avfoundation.mm.o
/tmp/nix-build-qtox-1.16.3.drv-0/source/src/platform/camera/avfoundation.mm:24:9: fatal error: 'AVFoundation/AVFoundation.h' file not found
#import <AVFoundation/AVFoundation.h>
        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/qtox_static.dir/build.make:2090: CMakeFiles/qtox_static.dir/src/platform/camera/avfoundation.mm.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: CMakeFiles/qtox_static.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/0jxksaas0ps136nr81il9na45zg0sr17-qtox-1.16.3.drv' failed with exit code 2
error: build of '/nix/store/0jxksaas0ps136nr81il9na45zg0sr17-qtox-1.16.3.drv' failed
```
