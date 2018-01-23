From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.18 -> 8.13.19
Date: Tue, 23 Jan 2018 17:39:59 +0000
Message-ID: <34196.r90915710@nixpkgs.nixlore.dev>
In-Reply-To: <34196@nixpkgs.nixlore.dev>
References: <34196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34196#pullrequestreview-90915710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
configure flags: --prefix=/nix/store/f64n1rm1j720al1l247k3f8s1gzs0cga-abcm2ps-8.13.19 --INSTALL=install
Makefile created
config.h created
building
build flags: SHELL=/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash
gcc -g -O2 -Wall -pipe -DHAVE_PANGO=1 -I.  -c -o abcm2ps.o abcm2ps.c
/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash: gcc: command not found
make: *** [<builtin>: abcm2ps.o] Error 127
builder for '/nix/store/wzlv92p8fsjjinrbvc7nxai0s1jvs4z4-abcm2ps-8.13.19.drv' failed with exit code 2
error: build of '/nix/store/wzlv92p8fsjjinrbvc7nxai0s1jvs4z4-abcm2ps-8.13.19.drv' failed
```
