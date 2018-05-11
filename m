From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Fri, 11 May 2018 16:21:37 +0000
Message-ID: <33835.c388413121@nixpkgs.nixlore.dev>
In-Reply-To: <33835@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#issuecomment-388413121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33835&attempt_id=58c835e5-bb0f-4572-af13-0e31b35231fa)

Attempted: maxscale

Partial log (click to expand)
```
       __bos (__s), __fmt, __va_arg_pack ());
       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 94%] Linking CXX shared library libcache.so
[ 94%] Built target cache
cc1: all warnings being treated as errors
make[2]: *** [server/modules/routing/binlogrouter/CMakeFiles/maxbinlogcheck.dir/build.make:159: server/modules/routing/binlogrouter/CMakeFiles/maxbinlogcheck.dir/blr_slave.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:759: server/modules/routing/binlogrouter/CMakeFiles/maxbinlogcheck.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/rky2c2hpqqg4h4zvvr41aq538ax5f0xx-maxscale-2.1.16.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/rky2c2hpqqg4h4zvvr41aq538ax5f0xx-maxscale-2.1.16.drv' failed
```
