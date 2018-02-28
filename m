From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.1.5 -> 1.1.9
Date: Wed, 28 Feb 2018 04:16:50 +0000
Message-ID: <36027.c369116412@nixpkgs.nixlore.dev>
In-Reply-To: <36027@nixpkgs.nixlore.dev>
References: <36027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36027#issuecomment-369116412
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36027&attempt_id=dfebb5c7-d098-4a7d-a744-dcf9da0ad725)

Partial log (click to expand)
```
                ^
/tmp/nix-build-socket_wrapper-1.1.9.drv-0/socket_wrapper-1.1.9/src/socket_wrapper.c:112:24: note: expanded from macro 'FALL_THROUGH'
#  define FALL_THROUGH __attribute__ ((fallthrough))
                       ^
3 warnings and 2 errors generated.
make[2]: *** [src/CMakeFiles/socket_wrapper.dir/build.make:63: src/CMakeFiles/socket_wrapper.dir/socket_wrapper.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:86: src/CMakeFiles/socket_wrapper.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/blwd2qqpk6y232zwwfxgk5ysx4ssdxj5-socket_wrapper-1.1.9.drv' failed with exit code 2
error: build of '/nix/store/blwd2qqpk6y232zwwfxgk5ysx4ssdxj5-socket_wrapper-1.1.9.drv' failed
```
