From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.06.14 -> 0.09.46
Date: Sat, 17 Nov 2018 17:37:42 +0000
Message-ID: <50506.c439633973@nixpkgs.nixlore.dev>
In-Reply-To: <50506@nixpkgs.nixlore.dev>
References: <50506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50506#issuecomment-439633973
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50506&attempt_id=47c3733e-e888-452b-9c82-75dc720bfca1)

Attempted: stress-ng

Partial log (click to expand)
```
Undefined symbols for architecture x86_64:
  "_getentropy", referenced from:
      _shim_getrandom in shim.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:350: stress-ng] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-stress-ng-0.09.46.drv-0/stress-ng-0.09.46'
make: *** [Makefile:337: all] Error 2
builder for '/nix/store/lr7893vvqp9idq95xfwldmv07ll9gki7-stress-ng-0.09.46.drv' failed with exit code 2
error: build of '/nix/store/lr7893vvqp9idq95xfwldmv07ll9gki7-stress-ng-0.09.46.drv' failed
```
