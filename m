From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gildas: 20180601_a -> 20180701_a
Date: Wed, 25 Jul 2018 17:18:20 +0000
Message-ID: <42885.c407830370@nixpkgs.nixlore.dev>
In-Reply-To: <42885@nixpkgs.nixlore.dev>
References: <42885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42885#issuecomment-407830370
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42885&attempt_id=775c9628-246b-45cc-bfb9-dad2e8749cb3)

Attempted: gildas

Partial log (click to expand)
```
cp: cannot stat 'built/x86_64-linux-gfortran-openmp/gio_headers.mod': No such file or directory
make[2]: *** [/build/gildas-src-jul18a/admin/Makefile.build:344: /build/gildas-src-jul18a/integ/x86_64-linux-gfortran-openmp/include/gio_headers.mod] Error 1
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
make[2]: Leaving directory '/build/gildas-src-jul18a/kernel/include'
make[1]: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-jul18a/kernel'
make: *** [/build/gildas-src-jul18a/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/sbzfayd85d7bp7md6rsv70jw049b381d-gildas-20180701_a.drv' failed with exit code 2
error: build of '/nix/store/sbzfayd85d7bp7md6rsv70jw049b381d-gildas-20180701_a.drv' failed
```
