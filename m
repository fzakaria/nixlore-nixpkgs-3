From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aview: init at 1.3.0rc1
Date: Wed, 24 Jan 2018 00:37:27 +0000
Message-ID: <34168.r91032644@nixpkgs.nixlore.dev>
In-Reply-To: <34168@nixpkgs.nixlore.dev>
References: <34168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34168#pullrequestreview-91032644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
building
build flags: SHELL=/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash
clang -DHAVE_CONFIG_H -I. -I. -I.     -g -O2 -I/nix/store/x3l0yy47cx1fdjbg0gp0nihagrik6p9m-aalib-1.4rc5-dev/include -c image.c
image.c:3:10: fatal error: 'malloc.h' file not found
#include <malloc.h>
         ^~~~~~~~~~
1 error generated.
make: *** [Makefile:187: image.o] Error 1
builder for '/nix/store/wh0h426jqbmqg07qvqlcg09ldh849kyn-aview-1.3.0rc1.drv' failed with exit code 2
error: build of '/nix/store/wh0h426jqbmqg07qvqlcg09ldh849kyn-aview-1.3.0rc1.drv' failed
```
