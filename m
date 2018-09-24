From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] xfitter: init at 2.0.0
Date: Mon, 24 Sep 2018 19:27:16 +0000
Message-ID: <47291.c424095532@nixpkgs.nixlore.dev>
In-Reply-To: <47291@nixpkgs.nixlore.dev>
References: <47291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47291#issuecomment-424095532
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47291&attempt_id=2c95a7ee-c5d6-47ad-a5c9-b1d1682f485d)

Attempted: apfel, apfelgrid, applgrid, hoppet, mela, qcdnum, root5, xfitter

Partial log (click to expand)
```
Error: cannot open file "fcntl.h"  /build/root/cint/cint/lib/posix/posix.h:24:
!!!Removing /build/root/build/cint/ROOT/G__c_posix.c /build/root/build/cint/ROOT/G__c_posix.h !!!
make[2]: *** [cint/ROOT/CMakeFiles/posix.dir/build.make:63: cint/ROOT/G__c_posix.c] Error 1
make[1]: *** [CMakeFiles/Makefile2:738: cint/ROOT/CMakeFiles/posix.dir/all] Error 2
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/mja35xz9mpc5pbc2vdxppay0fkrv6dpq-root-5.34.36.drv' failed with exit code 2
cannot build derivation '/nix/store/rkd158n27grfx199abpn82yf5nlwhrgj-applgrid-1.4.70.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/y4a2k040q95m184wnbc2jd5xfvmyjacp-apfelgrid-1.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c55qsv91x7ask8lcxz6lfab6lw96r8wx-xfitter-2.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/c55qsv91x7ask8lcxz6lfab6lw96r8wx-xfitter-2.0.0.drv', '/nix/store/ma9pw2pjyw22pprbm0x2b2zabd0ws3rk-hoppet-1.2.0.drv', '/nix/store/mja35xz9mpc5pbc2vdxppay0fkrv6dpq-root-5.34.36.drv', '/nix/store/rkd158n27grfx199abpn82yf5nlwhrgj-applgrid-1.4.70.drv', '/nix/store/y4a2k040q95m184wnbc2jd5xfvmyjacp-apfelgrid-1.0.1.drv' failed
```
