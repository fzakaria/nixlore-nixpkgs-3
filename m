From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix perl DBI package, missing \t in Makefile
Date: Thu, 29 Nov 2018 18:47:58 +0000
Message-ID: <51239.c442948185@nixpkgs.nixlore.dev>
In-Reply-To: <51239@nixpkgs.nixlore.dev>
References: <51239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51239#issuecomment-442948185
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51239&attempt_id=4ed6c27f-28a3-4af1-a750-7a4eba6d4f9a)

Attempted: perlPackages.DBDSQLite

Partial log (click to expand)
```
cannot build derivation '/nix/store/xi9sgn3048lj803v4d1v2shxk2slbr3j-compiler-rt-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yi7541sc9idnm34avgjv79lr83v9xx7w-cctools-binutils-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s44bxprbaw3xk4xmsdgrd9f7hng8yc7f-cctools-binutils-darwin-wrapper.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6ffb1llwlajsqv70lbxf0fcgpn1ndim5-clang-wrapper-5.0.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5abj3lz9pim1dz5in17s5pp25mcg4x46-stdenv-darwin.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5h52p984b0bf1kk6ri3567jg7ljxbsp9-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/aa5njf9g08025khidgmv6m67hijvydcf-sqlite-3.25.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hc7kzd11s99jfdrsal3yx0rb36nxvkm5-perl5.28.0-DBI-1.641.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/8g1jndjarj1jxcgdymfirszj19413l1l-perl5.28.0-DBD-SQLite-1.58.drv': 4 dependencies couldn't be built
error: build of '/nix/store/8g1jndjarj1jxcgdymfirszj19413l1l-perl5.28.0-DBD-SQLite-1.58.drv' failed
```
