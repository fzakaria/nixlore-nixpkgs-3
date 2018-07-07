From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Sat, 07 Jul 2018 13:21:50 +0000
Message-ID: <42885.c403215326@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-403215326
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=5804f45a-00d2-42f0-946b-dd45f6274f5f)

Attempted: gildas

Partial log (click to expand)
```
-o /build/gildas-src-jul18a/integ/pc-linux-gfortran-openmp/lib/liblapack.so -L/build/gildas-src-jul18a/integ/pc-linux-gfortran-openmp/lib -L/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/lib -lblas   -lrt -lpthread -lm -ldl )
collect2: error: ld returned 1 exit status
make[2]: *** [/build/gildas-src-jul18a/admin/Makefile.build:280: /build/gildas-src-jul18a/integ/pc-linux-gfortran-openmp/lib/liblapack.so] Error 1
make[2]: Leaving directory '/build/gildas-src-jul18a/legacy/lapack'
make[1]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-jul18a/legacy'
make: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/plq0rgsf6k0nx0970afkrl0qdw6msmnc-gildas-20180701_a.drv' failed with exit code 2
note: build failure may have been caused by lack of free disk space
error: build of '/nix/store/plq0rgsf6k0nx0970afkrl0qdw6msmnc-gildas-20180701_a.drv' failed
```
