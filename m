From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gildas: 20181001_b -> 20181101_a
Date: Wed, 07 Nov 2018 08:45:54 +0000
Message-ID: <49834.c436548317@nixpkgs.nixlore.dev>
In-Reply-To: <49834@nixpkgs.nixlore.dev>
References: <49834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49834#issuecomment-436548317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49834&attempt_id=771d222b-3eaf-4e73-89d0-cdb25e9d34b6)

Attempted: gildas

Partial log (click to expand)
```
Warning: 'i2' may be used uninitialized in this function [-Wmaybe-uninitialized]
built/x86_64-linux-gfortran-openmp/deconv.f90:2318:0: Warning: 'i1' may be used uninitialized in this function [-Wmaybe-uninitialized]
make[3]: Leaving directory '/build/gildas-src-nov18a/packages/class/lib'
make[2]: *** [/build/gildas-src-nov18a/admin/Makefile.struct:19: default] Error 1
make[2]: Leaving directory '/build/gildas-src-nov18a/packages/class'
make[1]: *** [/build/gildas-src-nov18a/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-nov18a/packages'
make: *** [/build/gildas-src-nov18a/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/pnqcjn998xi4ch9v4j787qpfa48w9wix-gildas-20181101_a.drv' failed with exit code 2
error: build of '/nix/store/pnqcjn998xi4ch9v4j787qpfa48w9wix-gildas-20181101_a.drv' failed
```
