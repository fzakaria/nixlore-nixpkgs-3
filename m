From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gildas: 20180801_a -> 20180901_a
Date: Fri, 07 Sep 2018 16:39:05 +0000
Message-ID: <46159.c419496901@nixpkgs.nixlore.dev>
In-Reply-To: <46159@nixpkgs.nixlore.dev>
References: <46159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46159#issuecomment-419496901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46159&attempt_id=867428a7-f84e-4e9e-b827-ee74856ec1b2)

Attempted: gildas

Partial log (click to expand)
```
Warning: 'i2' may be used uninitialized in this function [-Wmaybe-uninitialized]
built/x86_64-linux-gfortran-openmp/deconv.f90:2318:0: Warning: 'i1' may be used uninitialized in this function [-Wmaybe-uninitialized]
make[3]: Leaving directory '/build/gildas-src-aug18b/packages/class/lib'
make[2]: *** [/build/gildas-src-aug18b/admin/Makefile.struct:19: default] Error 1
make[2]: Leaving directory '/build/gildas-src-aug18b/packages/class'
make[1]: *** [/build/gildas-src-aug18b/admin/Makefile.struct:19: default] Error 1
make[1]: Leaving directory '/build/gildas-src-aug18b/packages'
make: *** [/build/gildas-src-aug18b/admin/Makefile.struct:19: default] Error 1
builder for '/nix/store/ffxdmndzdx98c3v0q9s9v3r4vr2rix5p-gildas-20180801_b.drv' failed with exit code 2
error: build of '/nix/store/ffxdmndzdx98c3v0q9s9v3r4vr2rix5p-gildas-20180801_b.drv' failed
```
