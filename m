From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ted: init at 2.23
Date: Sat, 31 Mar 2018 20:20:33 +0000
Message-ID: <38252.c377720520@nixpkgs.nixlore.dev>
In-Reply-To: <38252@nixpkgs.nixlore.dev>
References: <38252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38252#issuecomment-377720520
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38252&attempt_id=88e6ece9-65ec-4158-8245-12173f9681cf)

Attempted: ted

Partial log (click to expand)
```
clang -g -O2 -I/nix/store/97sp2fls12j29fsfznpjqnh8max5v4wy-freetype-2.7.1-dev/include/freetype2 -I/nix/store/97sp2fls12j29fsfznpjqnh8max5v4wy-freetype-2.7.1-dev/include/freetype2 -I/nix/store/4qmrqhbnbh6nrqj95ymd8qxnrs6gcj4r-xproto-7.0.31/include -I/nix/store/127spfiigv502gv6q0pjdviir219fk01-libXft-2.3.2-dev/include  -I/nix/store/4qmrqhbnbh6nrqj95ymd8qxnrs6gcj4r-xproto-7.0.31/include -I/nix/store/38nimfc0r7vx2vy2nqyibli01ljpv9yf-libX11-1.6.5-dev/include -I/nix/store/96p8r2c4vmii4r4iyx2dva1k4hxw2ir0-kbproto-1.0.7/include -I/nix/store/4gxliil1zqpqidgdspg8rygvqp8cg7zs-libXpm-3.5.12-dev/include -I/nix/store/gngg6fi3jgijrq0v3z0a6n8p1r109z8r-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/q2msz613i3xi168gh3yn9ac5bpp5vs8h-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/k1zk26s88yi776639dll9a3n060gdc8c-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/srlcwaq125gpdr4wd7my73gw0xqad61r-glib-2.56.0/lib/glib-2.0/include -I/nix/store/95wq83h3yz5x8w5a7902cclh49hd1cb9-cairo-1.14.10-dev/include/cairo -I/nix/store/97sp2fls12j29fsfznpjqnh8max5v4wy-freetype-2.7.1-dev/include/freetype2 -I/nix/store/97sp2fls12j29fsfznpjqnh8max5v4wy-freetype-2.7.1-dev/include -I/nix/store/d7dznzs843lmdac4ns1qvl3ykf868i4s-pango-1.40.14-dev/include/pango-1.0 -I/nix/store/5bi7lrd2cmwva1fkk7xc3psjp5x1bv9i-gdk-pixbuf-2.36.7-dev/include/gdk-pixbuf-2.0 -I/nix/store/r4vb7b9kj829bgb8y2nwrn63kxq1im35-atk-2.28.1-dev/include/atk-1.0 -I../guiInterface -I../appFrame -I../drawMeta -I../appUtil -I../textEncoding -I../utilPs -I../docFont -I../bitmap -I../ind -I../include      -c -o drawDrawingSurfaceGtk.o drawDrawingSurfaceGtk.c
drawDrawingSurfaceGtk.c:429:13: fatal error: 'gdk/gdkx.h' file not found
#   include     <gdk/gdkx.h>
                ^~~~~~~~~~~~
1 error generated.
make[1]: *** [<builtin>: drawDrawingSurfaceGtk.o] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-ted-2.23.drv-0/Ted-2.23/appFrame'
make: *** [Makefile:212: lib/appFrame.a] Error 2
builder for '/nix/store/lxryl2r8lcxxcac2107y3bh0xkqwfkgc-ted-2.23.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/lxryl2r8lcxxcac2107y3bh0xkqwfkgc-ted-2.23.drv' failed
```
