From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: init at 1.7
Date: Tue, 20 Feb 2018 20:01:34 +0000
Message-ID: <35230.c367101196@nixpkgs.nixlore.dev>
In-Reply-To: <35230@nixpkgs.nixlore.dev>
References: <35230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35230#issuecomment-367101196
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35230&attempt_id=7d088c77-51d9-4ff3-b33d-7da9f22ea810)

Partial log (click to expand)
```
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/bash
gcc -O3 -m64 -Wall -Wextra -Wno-unused-parameter -Werror -Iinc -o bcal src/log.c src/bcal.c -lquadmath
gcc: error: unrecognized command line option '-m64'
make: *** [Makefile:14: bcal] Error 1
builder for '/nix/store/s7sndyxciyg3j1w12jy9y8nsc9q12aal-bcal-1.7.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/s7sndyxciyg3j1w12jy9y8nsc9q12aal-bcal-1.7.drv' failed
```
