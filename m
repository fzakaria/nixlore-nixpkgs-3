From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: 2.2.2 -> 2.3.2
Date: Mon, 23 Apr 2018 16:53:52 +0000
Message-ID: <36437.c383645890@nixpkgs.nixlore.dev>
In-Reply-To: <36437@nixpkgs.nixlore.dev>
References: <36437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36437#issuecomment-383645890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36437&attempt_id=7c0482b2-b71e-4b60-a27c-9e72a36d2c98)

Attempted: fflas-ffpack

Partial log (click to expand)
```
../configure: line 508: can't create lib/Makefile: nonexistent directory
../configure: line 508: can't create lib/Makefile: nonexistent directory
../configure: line 508: can't create lib/Makefile: nonexistent directory
../configure: line 509: can't create lib/Makefile: nonexistent directory
DONE configure
/nix/store/9vknvj1gnbd2mbci7sw07cy1lgyxxy02-stdenv-linux/setup: line 100: include/atlas_cacheedge.h: No such file or directory
builder for '/nix/store/ppbhwsd89zfhqv9l8j8zrz64m1bwnhvy-atlas-3.10.2.drv' failed with exit code 1
cannot build derivation '/nix/store/cfxdrhbk198r2dr2ivwgzrsw4cmww2ni-liblapack-3.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8fmb81p6llvqffmxgwapp8xfr908q6vl-fflas-ffpack-2.3.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/8fmb81p6llvqffmxgwapp8xfr908q6vl-fflas-ffpack-2.3.2.drv' failed
```
