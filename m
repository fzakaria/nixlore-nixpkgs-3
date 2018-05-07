From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmrig: 2.5.3 -> 2.6.1
Date: Mon, 07 May 2018 02:59:28 +0000
Message-ID: <40056.c386944316@nixpkgs.nixlore.dev>
In-Reply-To: <40056@nixpkgs.nixlore.dev>
References: <40056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40056#issuecomment-386944316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40056&attempt_id=67977253-db96-4d9c-abb4-8704913f79dc)

Attempted: xmrig

Partial log (click to expand)
```
/build/source/src/crypto/CryptoNight_arm.h:39:10: fatal error: crypto/c_keccak.h: No such file or directory
 #include "crypto/c_keccak.h"
          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/xmrig.dir/build.make:639: CMakeFiles/xmrig.dir/src/workers/CpuThread.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:68: CMakeFiles/xmrig.dir/all] Error 2
make: *** [Makefile:84: all] Error 2
builder for '/nix/store/9d821jkwkvg81kpw2gcls99iynw8csq8-xmrig-2.6.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/9d821jkwkvg81kpw2gcls99iynw8csq8-xmrig-2.6.1.drv' failed
```
