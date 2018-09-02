From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gcolor3:_2.2_=E2=86=92_2.3?=
Date: Sun, 02 Sep 2018 16:47:35 +0000
Message-ID: <45949.c417943663@nixpkgs.nixlore.dev>
In-Reply-To: <45949@nixpkgs.nixlore.dev>
References: <45949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45949#issuecomment-417943663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45949&attempt_id=51695a94-c0a9-48b9-995b-87ac2df16d92)

Attempted: gcolor3

Partial log (click to expand)
```
[12/18] Compiling C object 'src/src@@gcolor3@exe/gcolor3-color-selection.c.o'.
FAILED: src/src@@gcolor3@exe/gcolor3-color-selection.c.o
/nix/store/2gdwhdzhy4iwkp7fh8v6gy6nxj1zi9pv-clang-wrapper-5.0.2/bin/cc -Isrc/src@@gcolor3@exe -Isrc -I../src -Isrc/../data -I../src/../data -Isrc/.. -I../src/.. -I/nix/store/iqhfysn7yldnpii012ni8fs788pz8fcb-gtk+3-3.22.30-dev/include/gtk-3.0 -I/nix/store/14ji0qzxppxbx24w2dccglpjvwchy60c-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/bysph12diipmacijqkm76fg869n740dg-glib-2.56.0/lib/glib-2.0/include -I/nix/store/fcs8183pyn7akshb1ykn91wxmqh412x0-cairo-1.15.12-dev/include/cairo -I/nix/store/ys684rkpv2kiwldp63bxk4jyrwyk76g2-freetype-2.9-dev/include/freetype2 -I/nix/store/ys684rkpv2kiwldp63bxk4jyrwyk76g2-freetype-2.9-dev/include -I/nix/store/nfb968h86nsrb8sc956wrbbb2zfqk587-pango-1.42.1-dev/include/pango-1.0 -I/nix/store/69xz4v3nhbwqgr4nwfhmxmxl35qb3yc6-fribidi-1.0.5/include/fribidi -I/nix/store/11z8y89k6lx6rd4jwzyzs2s1siy9bgrr-gdk-pixbuf-2.36.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/ylp1i2zchllfhkb7nyaw3mqwsd8rs057-atk-2.28.1-dev/include/atk-1.0 -Xclang -fcolor-diagnostics -pipe -Wall -Winvalid-pch -Werror -std=c99 -O3  -MD -MQ 'src/src@@gcolor3@exe/gcolor3-color-selection.c.o' -MF 'src/src@@gcolor3@exe/gcolor3-color-selection.c.o.d' -o 'src/src@@gcolor3@exe/gcolor3-color-selection.c.o' -c ../src/gcolor3-color-selection.c
../src/gcolor3-color-selection.c:39:10: fatal error: 'gdk/gdkwayland.h' file not found
#include <gdk/gdkwayland.h>
         ^~~~~~~~~~~~~~~~~~
1 error generated.
ninja: build stopped: subcommand failed.
builder for '/nix/store/3y4v4cfpfbwpscy81hpxkjyj5fifb94m-gcolor3-2.3.drv' failed with exit code 1
error: build of '/nix/store/3y4v4cfpfbwpscy81hpxkjyj5fifb94m-gcolor3-2.3.drv' failed
```
