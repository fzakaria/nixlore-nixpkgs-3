From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] invoice2data: init at 0.2.93
Date: Mon, 28 May 2018 16:42:02 +0000
Message-ID: <40925.c392568144@nixpkgs.nixlore.dev>
In-Reply-To: <40925@nixpkgs.nixlore.dev>
References: <40925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40925#issuecomment-392568144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40925&attempt_id=b2e11296-1346-453d-a967-0975190be86a)

Attempted: invoice2data

Partial log (click to expand)
```
Running custom install script '/nix/store/vidjaj14dsiglsvghxrab1y74kad8d3l-python3-3.6.5/bin/python3.6m /nix/store/my0l9xm1rdav3kl4p65pfsl6jwwv3dl2-meson-0.46.1/bin/meson --internal gtkdoc --sourcedir=/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf --builddir=/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build --subdir=docs/reference/gdk-pixbuf --headerdirs=/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/gdk-pixbuf/.@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build/gdk-pixbuf/.@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/contrib/gdk-pixbuf-xlib/.@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build/contrib/gdk-pixbuf-xlib/. --mainfile=gdk-pixbuf.xml --modulename=gdk-pixbuf --mode=auto --scanargs=--deprecated-guards="GDK_PIXBUF_ENABLE_BROKEN|GDK_PIXBUF_DISABLE_DEPRECATED"@@--ignore-headers=pixops gdk-pixbuf-alias.h gdk-pixbuf-marshal.h gdk-pixbuf-private.h gdk-pixbuf-xlib-private.h io-gif-animation.h io-ani-animation.h xpm-color-table.h test-images.h --gobjects-types-file=gdk-pixbuf.types --fixxrefargs=--html-dir=/nix/store/ydw2g39hzpqq378b0073skd9vclc6hvz-gdk-pixbuf-2.36.12/share/gtk-doc/html@@--extra-dir=/nix/store/wispkb2kxmdx6i2mjn2d5dma7b811dkm-glib-2.56.0/share/gtk-doc/html/glib@@--extra-dir=/nix/store/wispkb2kxmdx6i2mjn2d5dma7b811dkm-glib-2.56.0/share/gtk-doc/html/gobject@@--extra-dir=/nix/store/wispkb2kxmdx6i2mjn2d5dma7b811dkm-glib-2.56.0/share/gtk-doc/html/gio --html-assets=composite.png --content-files=/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/docs/reference/gdk-pixbuf/gdk-pixbuf-from-drawables.xml@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/docs/reference/gdk-pixbuf/gdk-pixbuf-rendering.xml@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/docs/reference/gdk-pixbuf/gdk-pixbuf.xml@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/docs/reference/gdk-pixbuf/gdk-pixbuf-csource.xml@@/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/docs/reference/gdk-pixbuf/gdk-pixbuf-query-loaders.xml --cflags=-I/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build/. -I/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/. -I/nix/store/vs2dzm4a5armbqyza6fhvzgj8v0qxjnn-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/wispkb2kxmdx6i2mjn2d5dma7b811dkm-glib-2.56.0/lib/glib-2.0/include -D_REENTRANT --ldflags=-L/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build/gdk-pixbuf -Wl,-rpath,/private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build/gdk-pixbuf -lgdk_pixbuf-2.0 -lm -L/nix/store/wispkb2kxmdx6i2mjn2d5dma7b811dkm-glib-2.56.0/lib -lgobject-2.0 -lglib-2.0 -lgmodule-2.0 -lgio-2.0 --cc=/nix/store/2wc9z9plpwwmy1ck3g5wl34brcknvzp4-clang-wrapper-5.0.2/bin/cc --ld=/nix/store/2wc9z9plpwwmy1ck3g5wl34brcknvzp4-clang-wrapper-5.0.2/bin/cc'
FAILED: meson-install
/nix/store/vidjaj14dsiglsvghxrab1y74kad8d3l-python3-3.6.5/bin/python3.6m /nix/store/my0l9xm1rdav3kl4p65pfsl6jwwv3dl2-meson-0.46.1/bin/meson --internal install /private/tmp/nix-build-gdk-pixbuf-2.36.12.drv-0/gdk-pixbuf/build/meson-private/install.dat
ninja: build stopped: subcommand failed.
builder for '/nix/store/w6s56946m9lyljhydxnfkyfhvz0r0pyn-gdk-pixbuf-2.36.12.drv' failed with exit code 1
cannot build derivation '/nix/store/n6kdgmixl979ivyfyrzs75c6nnbl4f54-libgsf-1.14.42.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/v1ad828yrx7yxqap5slbrnh0w2vsqccc-librsvg-2.42.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vsmb1h825s0pczhr8gc4k28hcqs4iabr-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xkpjsw0m4kkzlh3dilf53by5mjinavg7-python2.7-invoice2data-0.2.93.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xkpjsw0m4kkzlh3dilf53by5mjinavg7-python2.7-invoice2data-0.2.93.drv' failed
```
