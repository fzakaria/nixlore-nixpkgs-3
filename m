From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] netcdfcxx4: 4.3.0 -> 4.3.1
Date: Mon, 23 Nov 2020 20:03:49 +0000
Message-ID: <69692.c732395483@nixpkgs.nixlore.dev>
In-Reply-To: <69692@nixpkgs.nixlore.dev>
References: <69692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69692#issuecomment-732395483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm nope

```
Making all in plugins
make[2]: Entering directory '/private/tmp/nix-build-netcdf-cxx4-4.3.1.drv-0/source/plugins'
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o H5Zbzip2.lo H5Zbzip2.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c H5Zbzip2.c  -fno-common -DPIC -o .libs/H5Zbzip2.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o blocksort.lo blocksort.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c blocksort.c  -fno-common -DPIC -o .libs/blocksort.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o huffman.lo huffman.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c huffman.c  -fno-common -DPIC -o .libs/huffman.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o crctable.lo crctable.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c crctable.c  -fno-common -DPIC -o .libs/crctable.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o randtable.lo randtable.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c randtable.c  -fno-common -DPIC -o .libs/randtable.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o compress.lo compress.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c compress.c  -fno-common -DPIC -o .libs/compress.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o decompress.lo decompress.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c decompress.c  -fno-common -DPIC -o .libs/decompress.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=compile clang -DHAVE_CONFIG_H -I. -I..  -I../cxx4   -g -O2 -c -o bzlib.lo bzlib.c
libtool: compile:  clang -DHAVE_CONFIG_H -I. -I.. -I../cxx4 -g -O2 -c bzlib.c  -fno-common -DPIC -o .libs/bzlib.o
/nix/store/k89nm2jva0qmvd970f84wq2iq1iwm9bs-bash-4.4-p23/bin/bash ../libtool  --tag=CC   --mode=link clang  -g -O2 -module -avoid-version -shared -export-dynamic -no-undefined  -o libh5bzip2.la -rpath /nix/store/m21s2xx1rvyyj288jrg6d5hb0k1nw4xj-netcdf-cxx4-4.3.1/lib H5Zbzip2.lo blocksort.lo huffman.lo crctable.lo randtable.lo compress.lo decompress.lo bzlib.lo    -lnetcdf
libtool: link: clang  -o .libs/libh5bzip2.so -bundle  .libs/H5Zbzip2.o .libs/blocksort.o .libs/huffman.o .libs/crctable.o .libs/randtable.o .libs/compress.o .libs/decompress.o .libs/bzlib.o   -lnetcdf  -g -O2
Undefined symbols for architecture x86_64:
  "_H5free_memory", referenced from:
      _H5Z_filter_bzip2 in H5Zbzip2.o
ld: symbol(s) not found for architecture x86_64
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:468: libh5bzip2.la] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-netcdf-cxx4-4.3.1.drv-0/source/plugins'
make[1]: *** [Makefile:543: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-netcdf-cxx4-4.3.1.drv-0/source'
make: *** [Makefile:413: all] Error 2
```
