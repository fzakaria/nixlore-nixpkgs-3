From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_babl:_0.1.66_=E2=86=92_0.1.72?=
Date: Sat, 31 Aug 2019 20:57:30 +0000
Message-ID: <67416.c526864719@nixpkgs.nixlore.dev>
In-Reply-To: <67416@nixpkgs.nixlore.dev>
References: <67416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67416#issuecomment-526864719
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A babl
these derivations will be built:
  /nix/store/grb3s8r7dpsac1b3051hpzqdlcif3vj7-babl-0.1.72.drv
building '/nix/store/grb3s8r7dpsac1b3051hpzqdlcif3vj7-babl-0.1.72.drv'...
unpacking sources
unpacking source archive /nix/store/30ybxjmv6wly3x4a40xn33z9yzjxzll8-babl-0.1.72.tar.xz
source root is babl-0.1.72
setting SOURCE_DATE_EPOCH to timestamp 1566504728 of file babl-0.1.72/tools/trc-validator.c
patching sources
applying patch /nix/store/bypaaxjn4s9j2qsnsfr7i2ijg9c3kvmq-fix-darwin.patch
patching file babl/meson.build
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/lib --libexecdir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/libexec         --bindir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/bin --sbindir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/sbin         --includedir=/nix/store/sg1r5s1q7zb29hi098n3ys0kbn97hd31-babl-0.1.72-dev/include         --mandir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/share/man --infodir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/share/info         --localedir=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/9bijxlwhp9sg131fzmdqnxkrm45ar8xx-babl-0.1.72
The Meson build system
Version: 0.50.1
Source dir: /build/babl-0.1.72
Build dir: /build/babl-0.1.72/build
Build type: native build
Project name: babl
Project version: 0.1.72
Native C compiler: /nix/store/lx6864ghrs5jlpnpdg0gblybjmnindjc-gcc-wrapper-7.4.0/bin/cc (gcc 7.4.0 "gcc (GCC) 7.4.0")
Build machine cpu family: x86_64
Build machine cpu: x86_64
Message: Architecture: x86_64
Message: Host os: linux
Message: Build os: linux
Compiler for C supports arguments -Ofast: YES
Compiler for C supports arguments -Wdeclaration-after-statement: YES
Compiler for C supports arguments -Winit-self: YES
Compiler for C supports arguments -Wmissing-declarations: YES
Compiler for C supports arguments -Wmissing-prototypes: YES
Compiler for C supports arguments -Wold-style-definition: YES
Compiler for C supports arguments -Wpointer-arith: YES
Compiler for C supports arguments -mmmx: YES
Message: mmx assembly available
Compiler for C supports arguments -msse: YES
Message: sse assembly available
Compiler for C supports arguments -mfpmath=sse: YES
Compiler for C supports arguments -msse2: YES
Message: sse2 assembly available
Compiler for C supports arguments -msse4.1: YES
Message: sse4.1 assembly available
Compiler for C supports arguments -mavx2: YES
Message: avx2 assembly available
Compiler for C supports arguments -mf16c: YES
Message: Can compile half-floating point code (f16c)
Has header "dlfcn.h" : YES
Has header "dl.h" : NO
Checking for function "gettimeofday" : YES
Checking for function "rint" : NO
Checking for function "srandom" : YES
Found pkg-config: /nix/store/6a6hch12valsh0hhs9qmh7v9bzg0r1zg-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Dependency lcms2 found: YES 2.9
Library m found: YES
Dependency threads found: YES
Library dl found: YES
Program env found: YES (/nix/store/x0xf8v9fxf3jk8zln1cwlsrmhqvp0f88-coreutils-8.31/bin/env)
Program git found: NO
Program rsvg-convert found: NO
Program test found: YES (/nix/store/x0xf8v9fxf3jk8zln1cwlsrmhqvp0f88-coreutils-8.31/bin/test)
Program w3m found: NO
Configuring config.h using configuration
Using meson's python ['/nix/store/xw06hkwpxyjxil3d5h374imxp3qhkscq-python3-3.7.4/bin/python3.7']
Compiler for C supports link arguments -Wl,--version-script,babl.map: NO
Configuring babl-version.h using configuration
Program tools/xml_insert.sh found: YES (/build/babl-0.1.72/docs/tools/xml_insert.sh)
Configuring index-static.html using configuration
Build targets in project: 77
Found ninja-1.9.0 at /nix/store/q6a1vhf21mcp7vyr0v3nvq6bb1ja718l-ninja-1.9.0/bin/ninja
meson: enabled parallel building
building
build flags: -j8 -l8
[1/185] Compiling C object 'babl/base/935b676@@babl_base@sta/babl-base.c.o'.
[2/185] Compiling C object 'babl/base/935b676@@babl_base@sta/pow-24.c.o'.
[3/185] Compiling C object 'babl/base/935b676@@babl_base@sta/type-float.c.o'.
[4/185] Compiling C object 'babl/base/935b676@@babl_base@sta/formats.c.o'.
[5/185] Compiling C object 'babl/base/935b676@@babl_base@sta/type-half.c.o'.
[6/185] Compiling C object 'babl/base/935b676@@babl_base@sta/model-ycbcr.c.o'.
[7/185] Compiling C object 'babl/base/935b676@@babl_base@sta/model-cmyk.c.o'.
[8/185] Compiling C object 'babl/base/935b676@@babl_base@sta/type-u15.c.o'.
[9/185] Compiling C object 'babl/base/935b676@@babl_base@sta/type-u32.c.o'.
[10/185] Compiling C object 'babl/base/935b676@@babl_base@sta/type-u16.c.o'.
[11/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-component.c.o'.
[12/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-core.c.o'.
[13/185] Compiling C object 'babl/base/935b676@@babl_base@sta/type-u8.c.o'.
[14/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-cache.c.o'.
[15/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-cpuaccel.c.o'.
[16/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-conversion.c.o'.
[17/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-db.c.o'.
[18/185] Generating babl.map with a meson_exe.py custom command.
[19/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-extension.c.o'.
[20/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-fish-simple.c.o'.
[21/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-fish.c.o'.
[22/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-hash-table.c.o'.
[23/185] Compiling C object 'babl/base/935b676@@babl_base@sta/model-gray.c.o'.
[24/185] Compiling C object 'babl/base/935b676@@babl_base@sta/model-rgb.c.o'.
[25/185] Linking static target babl/base/libbabl_base.a.
[26/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-fish-path.c.o'.
[27/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-format.c.o'.
[28/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-image.c.o'.
[29/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-internal.c.o'.
[30/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-list.c.o'.
[31/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-introspect.c.o'.
[32/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-mutex.c.o'.
[33/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-fish-reference.c.o'.
[34/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-memory.c.o'.
[35/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-ref-pixels.c.o'.
[36/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-sampling.c.o'.
[37/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-model.c.o'.
[38/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-sanity.c.o'.
[39/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-version.c.o'.
[40/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-util.c.o'.
[41/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-type.c.o'.
[42/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-palette.c.o'.
[43/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl.c.o'.
[44/185] Compiling C object 'extensions/20ef773@@u16@sha/u16.c.o'.
[45/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-trc.c.o'.
[46/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-polynomial.c.o'.
[47/185] Compiling C object 'extensions/20ef773@@double@sha/double.c.o'.
[48/185] Compiling C object 'extensions/20ef773@@u32@sha/u32.c.o'.
[49/185] Compiling C object 'extensions/20ef773@@fast-float@sha/fast-float.c.o'.
[50/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-icc.c.o'.
[51/185] Compiling C object 'babl/4170c83@@babl-0.1@sha/babl-space.c.o'.
[52/185] Compiling C object 'extensions/20ef773@@gegl-fixups@sha/gegl-fixups.c.o'.
[53/185] Compiling C object 'extensions/20ef773@@half@sha/half.c.o'.
[54/185] Linking target babl/libbabl-0.1.so.0.171.1.
[55/185] Compiling C object 'extensions/20ef773@@float@sha/float.c.o'.
[56/185] Compiling C object 'extensions/20ef773@@cairo@sha/cairo.c.o'.
[57/185] Compiling C object 'extensions/20ef773@@gggl-table-lies@sha/gggl-table-lies.c.o'.
[58/185] Compiling C object 'extensions/20ef773@@gggl-table@sha/gggl-table.c.o'.
[59/185] Generating symbol file 'babl/4170c83@@babl-0.1@sha/libbabl-0.1.so.0.171.1.symbols'.
[60/185] Compiling C object 'extensions/20ef773@@gimp-8bit@sha/gimp-8bit.c.o'.
[61/185] Linking target extensions/u16.so.
[62/185] Compiling C object 'extensions/20ef773@@gggl-lies@sha/gggl-lies.c.o'.
[63/185] Compiling C object 'extensions/20ef773@@grey@sha/grey.c.o'.
[64/185] Linking target extensions/u32.so.
[65/185] Linking target extensions/cairo.so.
[66/185] Compiling C object 'extensions/20ef773@@HCY@sha/HCY.c.o'.
[67/185] Linking target extensions/double.so.
[68/185] Linking target extensions/fast-float.so.
[69/185] Linking target extensions/half.so.
[70/185] Linking target extensions/float.so.
[71/185] Linking target extensions/HCY.so.
[72/185] Linking target extensions/gggl-lies.so.
[73/185] Linking target extensions/gegl-fixups.so.
[74/185] Generating ColorManagement.html with a custom command.
[75/185] Linking target extensions/gggl-table-lies.so.
[76/185] Generating UnifiedAlpha.html with a custom command.
[77/185] Linking target extensions/gggl-table.so.
[78/185] Linking target extensions/gimp-8bit.so.
[79/185] Linking target extensions/grey.so.
[80/185] Compiling C object 'extensions/20ef773@@naive-CMYK@sha/naive-CMYK.c.o'.
[81/185] Compiling C object 'extensions/20ef773@@gggl@sha/gggl.c.o'.
[82/185] Linking target extensions/naive-CMYK.so.
[83/185] Compiling C object 'extensions/20ef773@@HSL@sha/HSL.c.o'.
[84/185] Linking target extensions/gggl.so.
[85/185] Compiling C object 'extensions/20ef773@@HSV@sha/HSV.c.o'.
[86/185] Linking target extensions/HSL.so.
[87/185] Compiling C object 'extensions/20ef773@@CIE@sha/CIE.c.o'.
[88/185] Linking target extensions/HSV.so.
[89/185] Compiling C object 'extensions/20ef773@@sse2-int16@sha/sse2-int16.c.o'.
[90/185] Linking target extensions/CIE.so.
[91/185] Linking target extensions/sse2-int16.so.
[92/185] Compiling C object 'extensions/20ef773@@sse-half@sha/sse-half.c.o'.
[93/185] Linking target extensions/sse-half.so.
[94/185] Compiling C object 'extensions/20ef773@@sse2-int8@sha/sse2-int8.c.o'.
[95/185] Compiling C object 'extensions/20ef773@@sse4-int8@sha/sse4-int8.c.o'.
[96/185] Linking target extensions/sse2-int8.so.
[97/185] Generating Babl-0.1.gir with a custom command.
g-ir-scanner: link: gcc -o /build/babl-0.1.72/build/tmp-introspectwyzkflun/Babl-0.1 /build/babl-0.1.72/build/tmp-introspectwyzkflun/Babl-0.1.o -L. -Wl,-rpath,. -Wl,--no-as-needed -L/nix/store/484b7za7i121bw844bqja5vcf62ayfwa-lcms2-2.9/lib -Wl,-rpath,/nix/store/484b7za7i121bw844bqja5vcf62ayfwa-lcms2-2.9/lib -L/build/babl-0.1.72/build/babl -Wl,-rpath,/build/babl-0.1.72/build/babl -L/nix/store/484b7za7i121bw844bqja5vcf62ayfwa-lcms2-2.9/lib -Wl,-rpath,/nix/store/484b7za7i121bw844bqja5vcf62ayfwa-lcms2-2.9/lib -lbabl-0.1 -lm -ldl -llcms2 -L/nix/store/9gvnlkyjabbhl26ijy4apv62dga430y5-glib-2.60.6/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -pthread -lgmodule-2.0 -lglib-2.0
[98/185] Compiling C object 'extensions/20ef773@@two-table@sha/two-table.c.o'.
[99/185] Linking target extensions/sse4-int8.so.
[100/185] Generating Babl-0.1.typelib with a custom command.
[101/185] Linking target extensions/two-table.so.
[102/185] Compiling C object 'tests/59830eb@@cairo_cmyk_hack@exe/cairo_cmyk_hack.c.o'.
[103/185] Compiling C object 'tests/59830eb@@cairo-RGB24@exe/cairo-RGB24.c.o'.
[104/185] Compiling C object 'tests/59830eb@@babl_class_name@exe/babl_class_name.c.o'.
[105/185] Compiling C object 'extensions/20ef773@@ycbcr@sha/ycbcr.c.o'.
[106/185] Linking target tests/cairo_cmyk_hack.
[107/185] Compiling C object 'tests/59830eb@@chromaticities@exe/chromaticities.c.o'.
[108/185] Linking target tests/cairo-RGB24.
[109/185] Linking target tests/babl_class_name.
[110/185] Linking target extensions/ycbcr.so.
[111/185] Compiling C object 'tests/59830eb@@extract@exe/extract.c.o'.
[112/185] Linking target tests/chromaticities.
[113/185] Compiling C object 'extensions/20ef773@@sse2-float@sha/sse2-float.c.o'.
[114/185] Compiling C object 'tests/59830eb@@floatclamp@exe/floatclamp.c.o'.
[115/185] Compiling C object 'extensions/20ef773@@simple@sha/simple.c.o'.
[116/185] Compiling C object 'extensions/20ef773@@avx2-int8@sha/avx2-int8.c.o'.
[117/185] Compiling C object 'tests/59830eb@@format_with_space@exe/format_with_space.c.o'.
[118/185] Linking target tests/extract.
[119/185] Compiling C object 'tests/59830eb@@float-to-8bit@exe/float-to-8bit.c.o'.
[120/185] Linking target extensions/sse2-float.so.
[121/185] Linking target tests/floatclamp.
[122/185] Linking target extensions/simple.so.
[123/185] Compiling C object 'tests/59830eb@@grayscale_to_rgb@exe/grayscale_to_rgb.c.o'.
[124/185] Linking target extensions/avx2-int8.so.
[125/185] Linking target tests/format_with_space.
[126/185] Compiling C object 'tests/59830eb@@hsl@exe/hsl.c.o'.
[127/185] Linking target tests/float-to-8bit.
[128/185] Compiling C object 'tests/59830eb@@nop@exe/nop.c.o'.
[129/185] Compiling C object 'tests/59830eb@@hsva@exe/hsva.c.o'.
[130/185] Compiling C object 'tests/59830eb@@models@exe/models.c.o'.
[131/185] Linking target tests/grayscale_to_rgb.
[132/185] Compiling C object 'tests/59830eb@@n_components@exe/n_components.c.o'.
[133/185] Linking target tests/hsl.
[134/185] Linking target tests/nop.
[135/185] Linking target tests/hsva.
[136/185] Linking target tests/models.
[137/185] Linking target tests/n_components.
[138/185] Compiling C object 'tests/59830eb@@n_components_cast@exe/n_components_cast.c.o'.
[139/185] Compiling C object 'tests/59830eb@@rgb_to_bgr@exe/rgb_to_bgr.c.o'.
[140/185] Compiling C object 'tests/59830eb@@sanity@exe/sanity.c.o'.
[141/185] Compiling C object 'tests/59830eb@@srgb_to_lab_u8@exe/srgb_to_lab_u8.c.o'.
[142/185] Compiling C object 'tests/59830eb@@rgb_to_ycbcr@exe/rgb_to_ycbcr.c.o'.
[143/185] Compiling C object 'tests/59830eb@@palette@exe/palette.c.o'.
[144/185] Compiling C object 'tests/59830eb@@transparent@exe/transparent.c.o'.
[145/185] Linking target tests/n_components_cast.
[146/185] Linking target tests/rgb_to_bgr.
[147/185] Linking target tests/sanity.
[148/185] Linking target tests/srgb_to_lab_u8.
[149/185] Linking target tests/palette.
[150/185] Linking target tests/rgb_to_ycbcr.
[151/185] Compiling C object 'tests/59830eb@@alpha_symmetric_transform@exe/alpha_symmetric_transform.c.o'.
[152/185] Linking target tests/transparent.
[153/185] Compiling C object 'tests/59830eb@@concurrency-stress-test@exe/concurrency-stress-test.c.o'.
[154/185] Compiling C object 'tests/59830eb@@palette-concurrency-stress-test@exe/palette-concurrency-stress-test.c.o'.
[155/185] Compiling C object 'tests/59830eb@@types@exe/types.c.o'.
[156/185] Linking target tests/alpha_symmetric_transform.
[157/185] Linking target tests/concurrency-stress-test.
[158/185] Compiling C object 'tools/f9d35d4@@babl_fish_path_fitness@exe/babl_fish_path_fitness.c.o'.
[159/185] Compiling C object 'tools/f9d35d4@@babl-benchmark@exe/babl-benchmark.c.o'.
[160/185] Compiling C object 'tools/f9d35d4@@babl-html-dump@exe/babl-html-dump.c.o'.
[161/185] Linking target tests/palette-concurrency-stress-test.
[162/185] Linking target tests/types.
[163/185] Linking target tools/babl-html-dump.
[164/185] Linking target tools/babl_fish_path_fitness.
[165/185] Linking target tools/babl-benchmark.
[166/185] Compiling C object 'tools/f9d35d4@@babl-icc-rewrite@exe/babl-icc-rewrite.c.o'.
[167/185] Compiling C object 'tools/f9d35d4@@babl-verify@exe/babl-verify.c.o'.
[168/185] Compiling C object 'tools/f9d35d4@@conversions@exe/conversions.c.o'.
[169/185] Compiling C object 'tools/f9d35d4@@formats@exe/formats.c.o'.
[170/185] Linking target tools/babl-verify.
[171/185] Linking target tools/babl-icc-rewrite.
[172/185] Compiling C object 'tools/f9d35d4@@introspect@exe/introspect.c.o'.
[173/185] Compiling C object 'tools/f9d35d4@@trc-validator@exe/trc-validator.c.o'.
[174/185] Linking target tools/conversions.
[175/185] Generating CMYK.html with a custom command.
[176/185] Linking target tools/formats.
[177/185] Generating OldNews.html with a custom command.
[178/185] Generating Glossary.html with a custom command.
[179/185] Generating index.html with a custom command.
[180/185] Linking target tools/introspect.
[181/185] Linking target tools/trc-validator.
[182/185] Generating index.html.tmp with a meson_exe.py custom command.
[183/185] Compiling C object 'tools/f9d35d4@@babl-icc-dump@exe/babl-icc-dump.c.o'.
[184/185] Generating Reference.html with a custom command.
[185/185] Linking target tools/babl-icc-dump.
running tests
check flags: -j8 -l8 test
[0/1] Running all tests.
 1/25 babl_class_name                         OK       0.16 s
 2/25 cairo_cmyk_hack                         OK       0.11 s
 3/25 cairo-RGB24                             OK       0.18 s
 4/25 chromaticities                          OK       0.22 s
 5/25 extract                                 OK       0.20 s
 6/25 floatclamp                              OK       0.16 s
 7/25 float-to-8bit                           OK       1.06 s
 8/25 format_with_space                       OK       0.13 s
 9/25 grayscale_to_rgb                        OK       0.21 s
10/25 hsl                                     OK       0.13 s
11/25 hsva                                    OK       0.13 s
12/25 models                                  OK       0.16 s
13/25 n_components                            OK       0.67 s
14/25 n_components_cast                       OK       0.48 s
15/25 nop                                     OK       0.12 s
16/25 palette                                 OK       2.25 s
17/25 rgb_to_bgr                              OK       0.19 s
18/25 rgb_to_ycbcr                            OK       0.14 s
19/25 sanity                                  OK       0.18 s
20/25 srgb_to_lab_u8                          OK       0.21 s
21/25 transparent                             OK       4.40 s
22/25 alpha_symmetric_transform               FAIL     0.19 s (exit status 255 or signal 127 SIGinvalid)
23/25 types                                   OK       0.14 s
24/25 concurrency-stress-test                 OK       0.39 s
25/25 palette-concurrency-stress-test         OK       0.77 s

Ok:                   24
Expected Fail:         0
Fail:                  1
Unexpected Pass:       0
Skipped:               0
Timeout:               0


The output from the failed tests:

22/25 alpha_symmetric_transform               FAIL     0.19 s (exit status 255 or signal 127 SIGinvalid)

--- command ---
LD_LIBRARY_PATH='/build/babl-0.1.72/build/babl' BABL_PATH='/build/babl-0.1.72/build/extensions' GI_TYPELIB_PATH='/build/babl-0.1.72/build/babl' /build/babl-0.1.72/build/tests/alpha_symmetric_transform
--- stdout ---

--- stderr ---
../babl/babl-internal.h:214 babl_log()
        separate alpha 10.2: 100000.007812500!=100000.000000000(ref)
../babl/babl-internal.h:214 babl_log()
        separate alpha 11.1: 49999.996093750!=50000.000000000(ref)
../babl/babl-internal.h:214 babl_log()
        separate alpha 11.2: 499999.968750000!=500000.000000000(ref)
../babl/babl-internal.h:214 babl_log()
        associatd-alpha 10.2: 100000.007812500!=100000.000000000(ref)
../babl/babl-internal.h:214 babl_log()
        associatd-alpha 11.1: 49999.992187500!=50000.000000000(ref)
../babl/babl-internal.h:214 babl_log()
        associatd-alpha 11.2: 499999.937500000!=500000.000000000(ref)
-------

Full log written to /build/babl-0.1.72/build/meson-logs/testlog.txt
FAILED: meson-test
/nix/store/l7ixazbbyyfhz5x68z8ydirhr3gqrap6-meson-0.50.1/bin/meson test --no-rebuild --print-errorlogs
ninja: build stopped: subcommand failed.
builder for '/nix/store/grb3s8r7dpsac1b3051hpzqdlcif3vj7-babl-0.1.72.drv' failed with exit code 1
error: build of '/nix/store/grb3s8r7dpsac1b3051hpzqdlcif3vj7-babl-0.1.72.drv' failed
```
Building babl is failing for me on nixpkgs@5865e1f4876.
