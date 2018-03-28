From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-calc: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 10:45:59 +0000
Message-ID: <37983.c376843366@nixpkgs.nixlore.dev>
In-Reply-To: <37983@nixpkgs.nixlore.dev>
References: <37983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37983#issuecomment-376843366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37983&attempt_id=5a91fea1-6880-4566-bbc4-6d15c826d4b5)

Attempted: mate.mate-calc

Partial log (click to expand)
```
      _main in mate-calc.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:767: mate-calc] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-mate-calc-1.20.1.drv-0/mate-calc-1.20.1/src'
make[1]: *** [Makefile:405: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-mate-calc-1.20.1.drv-0/mate-calc-1.20.1'
make: *** [Makefile:346: all] Error 2
builder for '/nix/store/d55lxv9c44y3wfawgfd80y1hj3zn7fk0-mate-calc-1.20.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/d55lxv9c44y3wfawgfd80y1hj3zn7fk0-mate-calc-1.20.1.drv' failed
```
