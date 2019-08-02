From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20190701_a -> 20190901_a
Date: Fri, 02 Aug 2019 08:39:21 +0000
Message-ID: <65726.c517614187@nixpkgs.nixlore.dev>
In-Reply-To: <65726@nixpkgs.nixlore.dev>
References: <65726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65726#issuecomment-517614187
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds on Linux, but on Darwin I get the following error:

```
gildas-src-aug19a/integ/x86_64-darwin-gfortran-openmp/bin/hlp2tex \
      -L/private/var/folders/r2/zwnv7zsd4bd99mqkn4mhqxn800034l/T/nix-build-gildas-20190801_a.drv-0/gildas-src-aug19a/integ/x86_64-darwin-gfortran-openmp/lib -L/nix/store/7nrhz57r0h1g4avg0ba9m2n8asfwdb61-python-2.7.16/lib   -L/nix/store/d0xg488j5iw4z5zd19cp8a1mjgcjg50n-gtk+-2.24.32/lib -L/nix/store/w9fnipb9ficaz1iv1fryl1pvhvmq9zvc-glib-2.60.4/lib -L/nix/store/gclh8scc9wffh1drbx73yamaksiyrl2z-cairo-1.16.0/lib -L/nix/store/9vkdlyk2nwz2rh7i88881bgp8px5v398-fontconfig-2.12.6-lib/lib -L/nix/store/vwdvgl2dcxyw14plyz9p4517i39m7381-freetype-2.10.0/lib -L/nix/store/sdxb2xv1i7a1vvjmqpcx6rrj1xc5sv3k-pango-1.43.0/lib -L/nix/store/vk2fjbcc34ccr91wqq2hglaymy4x5ixl-gdk-pixbuf-2.38.1/lib -L/nix/store/9789bxxhv5dcs23yiqfgifk8864c026j-atk-2.32.0/lib -lgtk-x11-2.0 -lgdk-x11-2.0 -lpangocairo-1.0 -latk-1.0 -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lpangoft2-1.0 -lpango-1.0 -lgobject-2.0 -lfontconfig -lfreetype -lgthread-2.0 -lglib-2.0 -L/nix/store/vvgvamfcrrkj4p57ff1krxnl8l6z5hc3-libpng-apng-1.6.37/lib -lpng16  -L/nix/store/7nrhz57r0h1g4avg0ba9m2n8asfwdb61-python-2.7.16/lib -ldl -framework CoreFoundation -lpython2.7 -L/nix/store/n3r2h80x5n0204vkvkhklpjj6gs4pljr-cfitsio-3.47/lib -L/nix/store/af9phazy6dmyy7zzcxf1rrzadgwgplc7-bzip2-1.0.6.0.1/lib -lcfitsio -lbz2  -lm -ldl
f951: Warning: unrecognized command line option '-Wno-unused-command-line-argument'
ld: framework not found CoreFoundation
```
