From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pango:_1.42.1_=E2=86=92_1.42.4?=
Date: Wed, 29 Aug 2018 20:54:38 +0000
Message-ID: <45764.c417102469@nixpkgs.nixlore.dev>
In-Reply-To: <45764@nixpkgs.nixlore.dev>
References: <45764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45764#issuecomment-417102469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45764&attempt_id=e1abf2f8-d2e5-4424-b835-41bcf1b83c25)

Attempted: pango

Partial log (click to expand)
```
[69/129] Generating symbol file 'pango/pango@@pangocairo-1.0@sha/libpangocairo-1.0.0.dylib.symbols'.
[70/129] Generating PangoCairo-1.0.gir with a custom command.
FAILED: pango/PangoCairo-1.0.gir
/nix/store/ylclig98kn1j7q8b2bl3l5bnb4sc98yb-gobject-introspection-1.56.0-dev/bin/g-ir-scanner -I/nix/store/ylclig98kn1j7q8b2bl3l5bnb4sc98yb-gobject-introspection-1.56.0-dev/include/gobject-introspection-1.0 -I/nix/store/14ji0qzxppxbx24w2dccglpjvwchy60c-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/bysph12diipmacijqkm76fg869n740dg-glib-2.56.0/lib/glib-2.0/include --no-libtool --namespace=PangoCairo --nsversion=1.0 --warn-all --output pango/PangoCairo-1.0.gir --c-include=pango/pangocairo.h --quiet -DPANGO_ENABLE_BACKEND -DPANGO_ENABLE_ENGINE -I/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/pango -I/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango -I./. -I../. -I./pango/. -I../pango/. -I./pango/. -I../pango/. -I./pango/. -I../pango/. -I./pango/. -I../pango/. --filelist=/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango/pango@@pangocairo-1.0@sha/PangoCairo_1.0_gir_filelist --include-uninstalled=pango/Pango-1.0.gir --include=GObject-2.0 --include=cairo-1.0 --symbol-prefix=pango_cairo --identifier-prefix=PangoCairo --pkg-export=pangocairo --cflags-begin -D_POSIX_C_SOURCE=200809L -D_POSIX_THREAD_SAFE_FUNCTIONS -D_GNU_SOURCE -I./. -I../. -I./pango/. -I../pango/. -I/nix/store/14ji0qzxppxbx24w2dccglpjvwchy60c-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/bysph12diipmacijqkm76fg869n740dg-glib-2.56.0/lib/glib-2.0/include -I/nix/store/9fcvvknzc56acknnbs4gpvxyj4zfi0s2-fribidi-1.0.5/include/fribidi -I/nix/store/g8bgy3i1423ffz65hlrnk0fzv56s34qc-harfbuzz-1.8.8-dev/include/harfbuzz -I/nix/store/gjp30amwqi242csh0rmj3iz482f59lk4-fontconfig-2.12.6-dev/include -I/nix/store/pqgilyfdkr9n5fl613s1brfjmw0511wr-expat-2.2.6-dev/include -I/nix/store/ys684rkpv2kiwldp63bxk4jyrwyk76g2-freetype-2.9-dev/include/freetype2 -I/nix/store/89xpcjfr4gd0x2dm1y7ajx71hmb0lh8n-xproto-7.0.31/include -I/nix/store/w7mhbz22z5jm1m3xq2vwm0pl8j62yvac-libXrender-0.9.10-dev/include -I/nix/store/5qm0mmhzb6j33qdr6644vq7fz3vbirpy-renderproto-0.11.1/include -I/nix/store/wpv5m1b54fhv0ad3xbvcqvf0j34ns40s-libX11-1.6.6-dev/include -I/nix/store/vlxmahi3mbq4hvddnxb9ql90dy8krl3h-kbproto-1.0.7/include -I/nix/store/nix00lgaprlpaxpcg29yrxjfx99whivz-libXft-2.3.2-dev/include -I/nix/store/fcs8183pyn7akshb1ykn91wxmqh412x0-cairo-1.15.12-dev/include/cairo -I/nix/store/ys684rkpv2kiwldp63bxk4jyrwyk76g2-freetype-2.9-dev/include --cflags-end -L/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango -L/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango -L/nix/store/9fcvvknzc56acknnbs4gpvxyj4zfi0s2-fribidi-1.0.5/lib --extra-library=pango-1.0 -L/nix/store/kwzlrnldqzch3z46rajix3wjdxfzhiv1-harfbuzz-1.8.8/lib -L/nix/store/k1w4sfd66mf7nslibwrkfxw7ycpwgll0-freetype-2.9/lib -L/nix/store/ys1sp7dmcibcii63hmdgi5wdfyc1m5l6-cairo-1.15.12/lib --extra-library=pangoft2-1.0 --add-include-path=/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango --add-include-path=/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango -L/private/tmp/nix-build-pango-1.42.4.drv-0/pango-1.42.4/build/pango -L/nix/store/9fcvvknzc56acknnbs4gpvxyj4zfi0s2-fribidi-1.0.5/lib -L/nix/store/kwzlrnldqzch3z46rajix3wjdxfzhiv1-harfbuzz-1.8.8/lib -L/nix/store/k1w4sfd66mf7nslibwrkfxw7ycpwgll0-freetype-2.9/lib -L/nix/store/ys1sp7dmcibcii63hmdgi5wdfyc1m5l6-cairo-1.15.12/lib --library pangocairo-1.0 --extra-library=m -L/nix/store/bysph12diipmacijqkm76fg869n740dg-glib-2.56.0/lib --extra-library=gobject-2.0 --extra-library=glib-2.0 -L/nix/store/9fcvvknzc56acknnbs4gpvxyj4zfi0s2-fribidi-1.0.5/lib --extra-library=fribidi -L/nix/store/kwzlrnldqzch3z46rajix3wjdxfzhiv1-harfbuzz-1.8.8/lib --extra-library=harfbuzz -L/nix/store/jl2j3xd11v3alimvfx0zg7qfk8gdx3sh-fontconfig-2.12.6-lib/lib -L/nix/store/k1w4sfd66mf7nslibwrkfxw7ycpwgll0-freetype-2.9/lib --extra-library=fontconfig --extra-library=freetype -L/nix/store/biihf7k6fwr5gy59f8n47jrmn7zmz4z1-libXrender-0.9.10/lib -L/nix/store/r4f1w1sqm04yxhm7bk74fas9ifz0k79v-libX11-1.6.6/lib --extra-library=Xrender --extra-library=X11 -L/nix/store/0mgpdp3hqrlixiqm0z2n7nwl10qsyw18-libXft-2.3.2/lib --extra-library=Xft -L/nix/store/ys1sp7dmcibcii63hmdgi5wdfyc1m5l6-cairo-1.15.12/lib --extra-library=cairo -framework CoreFoundation ApplicationServices
Usage: g-ir-scanner [options] sources

g-ir-scanner: error: no such option: -f
ninja: build stopped: subcommand failed.
builder for '/nix/store/g0f7ckb0svkzgkp08nh9x2xs6w51fv2s-pango-1.42.4.drv' failed with exit code 1
error: build of '/nix/store/g0f7ckb0svkzgkp08nh9x2xs6w51fv2s-pango-1.42.4.drv' failed
```
