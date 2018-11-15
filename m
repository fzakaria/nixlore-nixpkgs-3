From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdp: init at 3.0.4
Date: Thu, 15 Nov 2018 08:22:51 +0000
Message-ID: <49871.c438956298@nixpkgs.nixlore.dev>
In-Reply-To: <49871@nixpkgs.nixlore.dev>
References: <49871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49871#issuecomment-438956298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49871&attempt_id=5c1e73b2-03b1-4f21-9b75-f2cc76a08ee0)

Attempted: getdp

Partial log (click to expand)
```
[  2%] Building CXX object CMakeFiles/getdp.dir/Common/Message.cpp.o
/tmp/nix-build-getdp-3.0.3.drv-0/getdp-3.0.3-source/Common/Message.cpp:59:10: fatal error: 'Python.h' file not found
#include <Python.h>
         ^~~~~~~~~~
1 error generated.
make[2]: *** [CMakeFiles/getdp.dir/build.make:128: CMakeFiles/getdp.dir/Common/Message.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1097: CMakeFiles/getdp.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/5iznn70b85dx1367rkrxn19i1rlsnnx7-getdp-3.0.3.drv' failed with exit code 2
error: build of '/nix/store/5iznn70b85dx1367rkrxn19i1rlsnnx7-getdp-3.0.3.drv' failed
```
