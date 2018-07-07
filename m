From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: 2.4.1 -> 2.4.2
Date: Sat, 07 Jul 2018 23:18:12 +0000
Message-ID: <42970.c403249081@nixpkgs.nixlore.dev>
In-Reply-To: <42970@nixpkgs.nixlore.dev>
References: <42970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42970#issuecomment-403249081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42970&attempt_id=a2ab030c-17b5-4579-bb32-bb5f84b672e2)

Attempted: openshot-qt

Partial log (click to expand)
```
/build/source/src/Timeline.cpp:1433:1: fatal error: error writing to /build/ccd0UqNO.s: No space left on device
 }
 ^
compilation terminated.
make[2]: *** [src/CMakeFiles/openshot.dir/build.make:676: src/CMakeFiles/openshot.dir/Timeline.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:230: src/CMakeFiles/openshot.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/kc8jvvrp0sq4ly5cg2csc1y3k8mds7dh-libopenshot-0.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/b4hscf2q8a0nrmnxpzkp7k2pygq6djp3-openshot-qt-2.4.2.drv': 2 dependencies couldn't be built
error: build of '/nix/store/b4hscf2q8a0nrmnxpzkp7k2pygq6djp3-openshot-qt-2.4.2.drv' failed
```
