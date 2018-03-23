From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rawtherapee: 5.3 -> 5.4
Date: Fri, 23 Mar 2018 05:37:50 +0000
Message-ID: <37681.c375550668@nixpkgs.nixlore.dev>
In-Reply-To: <37681@nixpkgs.nixlore.dev>
References: <37681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37681#issuecomment-375550668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37681&attempt_id=3d1d640c-1844-4d9b-9d83-f730eed52f4c)

Attempted: rawtherapee

Partial log (click to expand)
```
libtool: install: /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c .libs/im-ti-et.soT /nix/store/kn72rmwgg1l8929cpfhvga59dl015vsc-gtk+3-3.22.29/lib/gtk-3.0/3.0.0/immodules/im-ti-et.so
libtool: install: /nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin/install -c .libs/im-ti-et.lai /nix/store/kn72rmwgg1l8929cpfhvga59dl015vsc-gtk+3-3.22.29/lib/gtk-3.0/3.0.0/immodules/im-ti-et.la
libtool: warning: relinking 'im-viqr.la'
libtool: install: (cd /build/gtk+-3.22.29/modules/input; /nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash "/build/gtk+-3.22.29/libtool"  --silent --tag CC --mode=relink gcc -g -O2 -Wall -rpath /nix/store/kn72rmwgg1l8929cpfhvga59dl015vsc-gtk+3-3.22.29/lib/gtk-3.0/3.0.0/immodules -avoid-version -module -o im-viqr.la -rpath /nix/store/kn72rmwgg1l8929cpfhvga59dl015vsc-gtk+3-3.22.29/lib/gtk-3.0/3.0.0/immodules imviqr.lo ../../gtk/libgtk-3.la -L/nix/store/dqlc8y4phlg1hmdbwkhqfwhnxcac88d1-glib-2.56.0/lib -L/nix/store/9kvpfpa2vcs4a94641c78rngcr68nkp6-libxkbcommon-0.8.0/lib -L/nix/store/bji4kya2y15b7rzjg4mkvwgz33h1y997-epoxy-1.5.0/lib -L/nix/store/3fzrydlpw9mdbwj0wrs8xc81lv7dm7a5-cairo-1.14.10/lib -L/nix/store/1di79yp70mjqj9b7cvapwinnzd4f1zj4-fontconfig-2.12.1-lib/lib -L/nix/store/vy2vddqwh19nrfnpwlcn3v0gwkjw938m-freetype-2.7.1/lib -L/nix/store/x69n0dbsa2mwy1hdlaw2h55yx0iwhldn-libX11-1.6.5/lib -L/nix/store/3xrqis0b99abj3jp7z5lj4q5slnd9sac-mesa-noglu-17.3.6/lib -L/nix/store/bdmj9gyjzljp7qv5f5h0c94b0prfdlxc-libXdamage-1.1.4/lib -L/nix/store/4ms7q603hdkzpy44zl75h9x844s18kb4-libXfixes-5.0.2/lib -L/nix/store/q6z04gm4hy6fplp6x2w6d1rvfxkdsv06-pango-1.40.14/lib -L/nix/store/hjrg57mcvazvs0d3harmmm46p2v5qfq6-gdk-pixbuf-2.36.11/lib -L/nix/store/5pbvwlagja5hfwcgicmh1z3njl40q582-atk-2.28.1/lib -L/nix/store/va2pakxz0sx4yzz3996sss8n13ryk8mh-at-spi2-atk-2.26.1/lib -L/nix/store/pm5qdchgnqlgpj9d8yjbvkyhwsidyk9p-libXcomposite-0.4.4/lib -L/nix/store/zmisv6z8525gx2g200bzrn1y1h8a4vwl-libXi-1.7.9/lib -L/nix/store/i41z0yiqfjww2l53pad76vqz1c44x21r-wayland-1.14.0/lib -lpangocairo-1.0 -lX11 -lXi -lXcomposite -lXdamage -lXfixes -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -latk-1.0 -latk-bridge-2.0 -lxkbcommon -lwayland-cursor -lwayland-egl -lwayland-client -lepoxy -lpangoft2-1.0 -lpango-1.0 -lfontconfig -lfreetype -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lm )
building of '/nix/store/jmq3gh63z4b5r4g4dbzyh516361pnswp-gtk+3-3.22.29.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mavq4r1l8ywm4irpi1wzmkgzbzzxym2z-gtkmm-3.22.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i36b1wkq7j5n59j3766v2n17slfgzhij-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/03gk320xi9bxis8bg8lkvs74mhs1yi55-libcanberra-0.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/maxdqyapiby4mwk873zg4zsvih7rn8i5-rawtherapee-5.4.drv': 3 dependencies couldn't be built
error: build of '/nix/store/maxdqyapiby4mwk873zg4zsvih7rn8i5-rawtherapee-5.4.drv' failed
```
