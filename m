From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python34: remove
Date: Sun, 04 Nov 2018 10:32:00 +0000
Message-ID: <49730.c435658295@nixpkgs.nixlore.dev>
In-Reply-To: <49730@nixpkgs.nixlore.dev>
References: <49730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49730#issuecomment-435658295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49730&attempt_id=924dd70a-573d-4964-9ab7-b470215eca04)

Attempted: retroarch

Partial log (click to expand)
```
In file included from ./libretro-common/include/glsym/glsym.h:26:
In file included from ./libretro-common/include/glsym/rglgen.h:32:
./libretro-common/include/glsym/rglgen_headers.h:27:10: fatal error: 'EGL/egl.h' file not found
#include <EGL/egl.h>
         ^~~~~~~~~~~
1 error generated.
make: *** [Makefile:171: obj-unix/release/gfx/drivers/gl.o] Error 1
builder for '/nix/store/bq9qhmyvklyg4nvry78faga876c13wdh-retroarch-bare-1.7.1.drv' failed with exit code 2
cannot build derivation '/nix/store/s6wy3jg8zlswgnpgmmyxmak2sz7dpgj4-retroarch-1.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/s6wy3jg8zlswgnpgmmyxmak2sz7dpgj4-retroarch-1.7.1.drv' failed
```
