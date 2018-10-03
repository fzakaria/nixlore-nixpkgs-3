From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxel: 0.8.0 -> 0.8.1
Date: Wed, 03 Oct 2018 18:22:03 +0000
Message-ID: <47789.c426743443@nixpkgs.nixlore.dev>
In-Reply-To: <47789@nixpkgs.nixlore.dev>
References: <47789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47789#issuecomment-426743443
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47789&attempt_id=597998e7-42ac-4e23-a18a-23430e0a5a0b)

Attempted: goxel

Partial log (click to expand)
```
Checking whether __GLIBC__ is declared... yes
scons: done reading SConscript files.
scons: Building targets ...
g++ -o ext_src/cycles/src/bvh/bvh.o -c -std=gnu++11 -Wall -Wno-narrowing -Ofast -msse2 -fno-tree-slp-vectorize -Werror -O3 -DNDEBUG -DHAVE_LIBPNG=1 -DCYCLES_STD_UNORDERED_MAP "-DCCL_NAMESPACE_BEGIN=namespace ccl {" -DCCL_NAMESPACE_END=} -DWITH_CUDA_DYNLOAD -DWITHOUT_OPENIMAGEIO -DWITH_GLEW_MX -DWITH_CYCLES -fno-var-tracking-assignments -Wno-sign-compare -Wno-strict-aliasing -Wno-uninitialized -Isrc -I/nix/store/xyw3mx62jq7q2lbjgbwk3x0jpd0ir7j2-gtk+3-3.22.30-dev/include/gtk-3.0 -I/nix/store/3hb96zvipz6pbh0224m57krn4c798yk3-glib-2.56.0-dev/include/glib-2.0 -I/nix/store/k85fwzv9ja76pcg76bwllk86xmvfvavf-glib-2.56.0/lib/glib-2.0/include -I/nix/store/yypzvjc6758xxbx2ffi2vqnm5hhvdj8f-cairo-1.15.12-dev/include/cairo -I/nix/store/35gg0p3l3nlg3d06b91z6wcpahandjcd-freetype-2.9-dev/include/freetype2 -I/nix/store/35gg0p3l3nlg3d06b91z6wcpahandjcd-freetype-2.9-dev/include -I/nix/store/h7d24b3ridl7ragi3j3wfgpl8m3an9kl-pango-1.42.4-dev/include/pango-1.0 -I/nix/store/ky9vmq5139z4bc8xpmy2ng7yb9yxx24j-gdk-pixbuf-2.36.12-dev/include/gdk-pixbuf-2.0 -I/nix/store/66jdmgciy2vp1mib5bxlhakva1r586c7-atk-2.28.1-dev/include/atk-1.0 -Iext_src/uthash -Iext_src/stb -Iext_src/noc -Iext_src/inih -Iext_src/cycles/src -Iext_src/cycles/third_party/atomic ext_src/cycles/src/bvh/bvh.cpp
g++: error: unrecognized command line option '-msse2'
scons: *** [ext_src/cycles/src/bvh/bvh.o] Error 1
scons: building terminated because of errors.
make: *** [Makefile:8: release] Error 2
builder for '/nix/store/9bv04fry8nyh7vkladxc638lccj7q6lq-goxel-0.8.1.drv' failed with exit code 2
error: build of '/nix/store/9bv04fry8nyh7vkladxc638lccj7q6lq-goxel-0.8.1.drv' failed
```
