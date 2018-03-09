From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropolis: 2010-12-18 -> 20100418
Date: Fri, 09 Mar 2018 08:41:02 +0000
Message-ID: <36617.c371749085@nixpkgs.nixlore.dev>
In-Reply-To: <36617@nixpkgs.nixlore.dev>
References: <36617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36617#issuecomment-371749085
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36617&attempt_id=b4af0a92-fc2a-4f96-9eb4-9c973b65fcf8)

Partial log (click to expand)
```
build flags: SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash
cd tcl ; make all
make[1]: Entering directory '/private/tmp/nix-build-micropolis-20100418.drv-0/micropolis-activity/src/tcl'
gcc -O3 -I. -DTCL_LIBRARY=\"/usr/local/lib/tcl\" -DIS_LINUX   -c -o regexp.o regexp.c
/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash: gcc: command not found
make[1]: *** [<builtin>: regexp.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-micropolis-20100418.drv-0/micropolis-activity/src/tcl'
make: *** [makefile:78: all] Error 2
builder for '/nix/store/g3qyp1lgpilpzgjym9hjvrvvdnvkqg05-micropolis-20100418.drv' failed with exit code 2
error: build of '/nix/store/g3qyp1lgpilpzgjym9hjvrvvdnvkqg05-micropolis-20100418.drv' failed
```
