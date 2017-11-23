From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.16 -> 8.13.17
Date: Thu, 23 Nov 2017 03:09:05 +0000
Message-ID: <31911.r78621204@nixpkgs.nixlore.dev>
In-Reply-To: <31911@nixpkgs.nixlore.dev>
References: <31911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31911#pullrequestreview-78621204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
Makefile created
config.h created
building
build flags: SHELL=/nix/store/hh833qm6lgb6cgr7z9vxkb72wikr4wwz-bash-4.4-p12/bin/bash
gcc -g -O2 -Wall -pipe -DHAVE_PANGO=1 -I.  -c -o abcm2ps.o abcm2ps.c
/nix/store/hh833qm6lgb6cgr7z9vxkb72wikr4wwz-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [<builtin>: abcm2ps.o] Error 127
builder for '/nix/store/2b877i84zgja1mw5kwrsn4mi8xy1xyq4-abcm2ps-8.13.17.drv' failed with exit code 2
error: build of '/nix/store/2b877i84zgja1mw5kwrsn4mi8xy1xyq4-abcm2ps-8.13.17.drv' failed on ‘mac1’
error: build of ‘/nix/store/2b877i84zgja1mw5kwrsn4mi8xy1xyq4-abcm2ps-8.13.17.drv’ failed
```
