From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfitter: runtime fixes
Date: Thu, 18 Oct 2018 18:28:04 +0000
Message-ID: <48675.c431114060@nixpkgs.nixlore.dev>
In-Reply-To: <48675@nixpkgs.nixlore.dev>
References: <48675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48675#issuecomment-431114060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48675&attempt_id=adcc89fa-afc6-4682-96b1-ba98989ac7a8)

Attempted: qcdnum, xfitter

Partial log (click to expand)
```
[ 16%] Building C object core/utils/CMakeFiles/rootcint.dir/__/clib/src/strlcpy.c.o
[ 16%] Building C object core/utils/CMakeFiles/rootcint.dir/__/clib/src/strlcat.c.o
[ 16%] Linking CXX executable ../../bin/rootcint
[ 16%] Built target rootcint
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/rc2469ifapcyqh45pw9axq4l62rxz0a0-root-5.34.36.drv' failed with exit code 2
cannot build derivation '/nix/store/2d6h2l6rq20ajpa14cmyijrz334w84px-applgrid-1.4.70.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/k2i4blnm1xg9mnyjpbiqgcqdximf97cr-apfelgrid-1.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8zag1a09zydp5iv0wsz50rlibwirwmxw-xfitter-2.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/8zag1a09zydp5iv0wsz50rlibwirwmxw-xfitter-2.0.0.drv' failed
```
