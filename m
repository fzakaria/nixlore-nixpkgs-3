From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: init at 1.7
Date: Tue, 20 Feb 2018 20:01:46 +0000
Message-ID: <35230.c367101255@nixpkgs.nixlore.dev>
In-Reply-To: <35230@nixpkgs.nixlore.dev>
References: <35230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35230#issuecomment-367101255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35230&attempt_id=e1058e90-6147-4363-b284-e5004f7ee7be)

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash
gcc -O3 -m64 -Wall -Wextra -Wno-unused-parameter -Werror -Iinc -o bcal src/bcal.c src/log.c -lquadmath
/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [Makefile:14: bcal] Error 127
builder for '/nix/store/ls0rk5m5vw7hanyidfr52dax3h713k3d-bcal-1.7.drv' failed with exit code 2
error: build of '/nix/store/ls0rk5m5vw7hanyidfr52dax3h713k3d-bcal-1.7.drv' failed
```
