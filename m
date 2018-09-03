From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Various build fixes
Date: Mon, 03 Sep 2018 18:26:12 +0000
Message-ID: <45967.c418173579@nixpkgs.nixlore.dev>
In-Reply-To: <45967@nixpkgs.nixlore.dev>
References: <45967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45967#issuecomment-418173579
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45967&attempt_id=2f7e2b0b-a842-442f-a685-19fd4cff088d)

Attempted: valadoc, SkypeExport, amule, imgcat, photoflow, sayonara, xfce4-13.xfce4-mixer

Partial log (click to expand)
```
g++: error: unrecognized command line option '-mno-sse3'; did you mean '-fno-dse'?
[97/311] Building CXX object src/CMakeFiles/pfbase.dir/operations/scale.cc.o
FAILED: src/CMakeFiles/pfbase.dir/operations/scale.cc.o
/nix/store/pcrn3iq0i5s590mlp8v6m7jp1rn7h61r-gcc-wrapper-7.3.0/bin/g++   -I/nix/store/gmy1pcllxkp7fwpq98ld1bgrzx22gl6l-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/8klbwrnv76g2fz8p8rbcg0qg3y5q3hhr-glib-2.56.0/lib/glib-2.0/include -I/nix/store/yb4kia0s0d1is3ia1lx1lb32cfbr1dhj-gtkmm-2.24.5-dev/include/gtkmm-2.4 -I/nix/store/siklys8wg531wbrbv9cjjx9zj0x1rjr7-gtkmm-2.24.5/lib/gtkmm-2.4/include -I/nix/store/yb4kia0s0d1is3ia1lx1lb32cfbr1dhj-gtkmm-2.24.5-dev/include/gdkmm-2.4 -I/nix/store/siklys8wg531wbrbv9cjjx9zj0x1rjr7-gtkmm-2.24.5/lib/gdkmm-2.4/include -I/nix/store/527xw24fzwq1hkd3yzffcr8g824cqfi5-glibmm-2.56.0-dev/include/giomm-2.4 -I/nix/store/55sj9nw451mbd9c704v3h0msc9fnbfyy-glibmm-2.56.0/lib/giomm-2.4/include -I/nix/store/527xw24fzwq1hkd3yzffcr8g824cqfi5-glibmm-2.56.0-dev/include/glibmm-2.4 -I/nix/store/55sj9nw451mbd9c704v3h0msc9fnbfyy-glibmm-2.56.0/lib/glibmm-2.4/include -I/nix/store/3zyhzhp70gc2y08cbcnqxnrp3wkn98gm-libsigc++-2.10.0/include/sigc++-2.0 -I/nix/store/3zyhzhp70gc2y08cbcnqxnrp3wkn98gm-libsigc++-2.10.0/lib/sigc++-2.0/include -I/nix/store/j8nwyym3x7k7ssa7a144b6rkm6m7jays-gtk+-2.24.32-dev/include/gtk-unix-print-2.0 -I/nix/store/j8nwyym3x7k7ssa7a144b6rkm6m7jays-gtk+-2.24.32-dev/include/gtk-2.0 -I/nix/store/qhi5ngxz13gqkk5x7g96nsh64rbhmvlq-gtk+-2.24.32/lib/gtk-2.0/include -I/nix/store/325s7f11pjgj4mp5ha4i94hxp7wr11zp-cairo-1.15.12-dev/include/cairo -I/nix/store/2nppjhfm4jiah3ib1vd6va06z5jmvnqs-freetype-2.9-dev/include/freetype2 -I/nix/store/2nppjhfm4jiah3ib1vd6va06z5jmvnqs-freetype-2.9-dev/include -I/nix/store/dkpp4c28cv9bdqzw6n1gkd8dnj364pdy-fontconfig-2.12.6-dev/include -I/nix/store/sj04c8mncaaczc0w50akgx1ygr9r835s-expat-2.2.6-dev/include -I/nix/store/rx3im9g1qhnijayx4kk1r4nkgdjm71hk-pango-1.42.1-dev/include/pango-1.0 -I/nix/store/d46jnjxzplb2b73clakwrvknh6npp3jq-fribidi-1.0.5/include/fribidi -I/nix/store/7rw34vjaip1pmnc6b7zq5vc35fq84f2a-gdk-pixbuf-2.36.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/7lx9a1anpcg60wnvhx1y7z1a2pqs2l6n-atk-2.28.1-dev/include/atk-1.0 -I/nix/store/ffiw6i8r8kzz7r0ams9hhcl84xpbkcp8-atkmm-2.24.2-dev/include/atkmm-1.6 -I/nix/store/9jmw1k0r28pg0haxvxlqshb4sswr809w-cairomm-1.12.2-dev/include/cairomm-1.0 -I/nix/store/q44x3zjfym2640vgkf60mmw0vzwghvj0-cairomm-1.12.2/lib/cairomm-1.0/include -I/nix/store/y31lb097r3pyzhz607cs91ws04cpvass-pangomm-2.40.1-dev/include/pangomm-1.4 -I/nix/store/myb1a1wkxnaxlznr4mc32ljs6184xcyx-pangomm-2.40.1/lib/pangomm-1.4/include -I/nix/store/cvz2biq9800bpj3h2d8h2hj8xrr6v3qa-pixman-0.34.0/include/pixman-1 -I../src/external -I/nix/store/h9cv9ra3vxi9hi50ja9clcz3nrq0b0xn-libtiff-4.0.9-dev/include -I/nix/store/6d9vv8sn1mcaia2ahxbdq5mm8nn4q9rf-libpng-apng-1.6.34-dev/include -I/nix/store/3772gv6vcx142pchwhzycffagjcs15y8-zlib-1.2.11-dev/include -I/nix/store/mwixsclhx182f88ha9ra04il8svsr4kb-libxml2-2.9.8-dev/include/libxml2 -I/nix/store/63hpm4l1klfvf328xf3dkfcmm59imx1s-libexif-0.6.21/include -I/nix/store/9rxlim7fplmkk8ls4dz8pinf56z4b1n3-vips-8.6.5/include -I../src -I../src/external/rawspeed/src/librawspeed -I../src/external/rawspeed/src/external -Isrc/external/rawspeed/src -I/nix/store/vxjw3lxklgvkrlpvr67xfqmqy47ps9y1-exiv2-0.26.2018.06.09-dev/include -I/nix/store/wd37cgprshsdlkxm3w9hfkry8skf1z20-lensfun-0.3.95/include -I/nix/store/wd37cgprshsdlkxm3w9hfkry8skf1z20-lensfun-0.3.95/include/lensfun -DPF_HAS_LENSFUN     -O3 -ftree-vectorize -DNDEBUG  -std=gnu++11 -march=nocona -mno-sse3 -mtune=generic -Wno-error=narrowing -Dgmic_build -Dcimg_use_vt100 -Dgmic_is_parallel -Dcimg_use_fftw3 -Dcimg_use_tiff -Dcimg_use_zlib -Dcimg_display=0 -fno-ipa-sra -fpermissive -I/build/source/src/dt -DLIBRAW_NODLL -DINSTALL_PREFIX='"/nix/store/5ifrm6vrqsv4kj091izl6l0hcsm03q0b-photoflow-unstable-2018-08-28"'  -DLOCALEDIR="/nix/store/5ifrm6vrqsv4kj091izl6l0hcsm03q0b-photoflow-unstable-2018-08-28/share/locale" -DGTKMM_2  -Wno-unused-parameter -Wno-deprecated-declarations -fPIC -MD -MT src/CMakeFiles/pfbase.dir/operations/scale.cc.o -MF src/CMakeFiles/pfbase.dir/operations/scale.cc.o.d -o src/CMakeFiles/pfbase.dir/operations/scale.cc.o -c ../src/operations/scale.cc
g++: error: unrecognized command line option '-mno-sse3'; did you mean '-fno-dse'?
[98/311] Building C object src/CMakeFiles/pfbase.dir/vips/sinkscreen_pf.c.o
[99/311] Building C object src/CMakeFiles/pfbase.dir/rt/rtengine/cJSON.c.o
ninja: build stopped: subcommand failed.
builder for '/nix/store/4qf6ri62djjnjfgdgs6qhs6xmdqq5ca6-photoflow-unstable-2018-08-28.drv' failed with exit code 1
error: build of '/nix/store/4qf6ri62djjnjfgdgs6qhs6xmdqq5ca6-photoflow-unstable-2018-08-28.drv' failed
```
