From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 24 Jul 2018 22:44:56 +0000
Message-ID: <43754.c407576027@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-407576027
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=0836e4cf-b31b-44aa-9681-ad32594e0ca0)

Attempted: rawtherapee, photivo, gimpPlugins.ufraw, digikam

Partial log (click to expand)
```
libtool: warning: relinking 'libcolor-selector-cmyk.la'
libtool: install: (cd /build/gimp-2.10.4/modules; /nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/bash "/build/gimp-2.10.4/libtool"  --silent --tag CC --mode=relink gcc -g -O2 -Wall -Wdeclaration-after-statement -Wmissing-prototypes -Werror=missing-prototypes -Wmissing-declarations -Winit-self -Wpointer-arith -Wmissing-format-attribute -Wformat-security -Wlogical-op -Wtype-limits -fno-common -fdiagnostics-show-option -Wreturn-type -avoid-version -module -o libcolor-selector-cmyk.la -rpath /nix/store/icjr955shkircrgk1n7lj1gyc78abiar-gimp-2.10.4/lib/gimp/2.0/modules color-selector-cmyk.lo ../libgimpconfig/libgimpconfig-2.0.la ../libgimpconfig/libgimpconfig-2.0.la ../libgimpcolor/libgimpcolor-2.0.la ../libgimpmodule/libgimpmodule-2.0.la ../libgimpwidgets/libgimpwidgets-2.0.la -L/nix/store/5zpwbnfcxd2fbz88ggdgvcxk6pikm5ms-glib-2.56.0/lib -L/nix/store/b5gaj546xr82xgm7jpr9v0gya428xxl6-gtk+-2.24.32/lib -L/nix/store/36wss0mmdkrda10js0qjm8b1vc03amry-cairo-1.15.12/lib -L/nix/store/cdisf4vdnyvnq6v00fkiw5pic03j2i8f-fontconfig-2.12.6-lib/lib -L/nix/store/cwyxm8581agbgcgn7fg19x9jlyb8a9p0-freetype-2.9/lib -L/nix/store/3yy2xb66h7w5gzxj1fy9a8wlrkdcl3bg-pango-1.42.1/lib -L/nix/store/6wwqxp3m8mqd59raa93wx0b5w49f2hq6-fribidi-1.0.4/lib -L/nix/store/cq8f9yirpl8zcjnn85zpdirz6vk7qpc6-gdk-pixbuf-2.36.12/lib -L/nix/store/gq16yywzk29n6v8krydm3v7cs6hi7diz-atk-2.28.1/lib -lgtk-x11-2.0 -lgdk-x11-2.0 -lpangocairo-1.0 -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lfribidi -lfontconfig -lfreetype -L/nix/store/awgy7d9k5qszrgk3iix5yfarr52vz07m-babl-0.1.52/lib -lbabl-0.1 -ljpeg )
libtool: install: /nix/store/9a5dzy2s4crybrlg075gpsk5w1861dxh-coreutils-8.29/bin/install -c .libs/libcolor-selector-cmyk.soT /nix/store/icjr955shkircrgk1n7lj1gyc78abiar-gimp-2.10.4/lib/gimp/2.0/modules/libcolor-selector-cmyk.so
libtool: install: /nix/store/9a5dzy2s4crybrlg075gpsk5w1861dxh-coreutils-8.29/bin/install -c .libs/libcolor-selector-cmyk.lai /nix/store/icjr955shkircrgk1n7lj1gyc78abiar-gimp-2.10.4/lib/gimp/2.0/modules/libcolor-selector-cmyk.la
libtool: warning: relinking 'libcolor-selector-water.la'
libtool: install: (cd /build/gimp-2.10.4/modules; /nix/store/n86k15k75jfjqx7k4lzprj055pm7ssjn-bash-4.4-p23/bin/bash "/build/gimp-2.10.4/libtool"  --silent --tag CC --mode=relink gcc -g -O2 -Wall -Wdeclaration-after-statement -Wmissing-prototypes -Werror=missing-prototypes -Wmissing-declarations -Winit-self -Wpointer-arith -Wmissing-format-attribute -Wformat-security -Wlogical-op -Wtype-limits -fno-common -fdiagnostics-show-option -Wreturn-type -avoid-version -module -o libcolor-selector-water.la -rpath /nix/store/icjr955shkircrgk1n7lj1gyc78abiar-gimp-2.10.4/lib/gimp/2.0/modules color-selector-water.lo ../libgimpconfig/libgimpconfig-2.0.la ../libgimpcolor/libgimpcolor-2.0.la ../libgimpmodule/libgimpmodule-2.0.la ../libgimpwidgets/libgimpwidgets-2.0.la -L/nix/store/5zpwbnfcxd2fbz88ggdgvcxk6pikm5ms-glib-2.56.0/lib -L/nix/store/b5gaj546xr82xgm7jpr9v0gya428xxl6-gtk+-2.24.32/lib -L/nix/store/36wss0mmdkrda10js0qjm8b1vc03amry-cairo-1.15.12/lib -L/nix/store/cdisf4vdnyvnq6v00fkiw5pic03j2i8f-fontconfig-2.12.6-lib/lib -L/nix/store/cwyxm8581agbgcgn7fg19x9jlyb8a9p0-freetype-2.9/lib -L/nix/store/3yy2xb66h7w5gzxj1fy9a8wlrkdcl3bg-pango-1.42.1/lib -L/nix/store/6wwqxp3m8mqd59raa93wx0b5w49f2hq6-fribidi-1.0.4/lib -L/nix/store/cq8f9yirpl8zcjnn85zpdirz6vk7qpc6-gdk-pixbuf-2.36.12/lib -L/nix/store/gq16yywzk29n6v8krydm3v7cs6hi7diz-atk-2.28.1/lib -lgtk-x11-2.0 -lgdk-x11-2.0 -lpangocairo-1.0 -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lglib-2.0 -lfribidi -lfontconfig -lfreetype -L/nix/store/awgy7d9k5qszrgk3iix5yfarr52vz07m-babl-0.1.52/lib -lbabl-0.1 -ljpeg )
libtool: install: /nix/store/9a5dzy2s4crybrlg075gpsk5w1861dxh-coreutils-8.29/bin/install -c .libs/libcolor-selector-water.soT /nix/store/icjr955shkircrgk1n7lj1gyc78abiar-gimp-2.10.4/lib/gimp/2.0/modules/libcolor-selector-water.so
building of '/nix/store/93jas32xxpzybx14wpjax46kd5ji1dh1-gimp-2.10.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9idkk252jccbxypay9rqyn37bd3jl93b-ufraw-0.22.drv': 1 dependencies couldn't be built
error: build of '/nix/store/96gdw80wisnrpglavyvasqzdl8v3l6rz-photivo-2014-01-25.drv', '/nix/store/9idkk252jccbxypay9rqyn37bd3jl93b-ufraw-0.22.drv', '/nix/store/ah4kri1swg64c4lhys6f1qiz2nirznp4-digikam-5.9.0.drv' failed
```
