From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc8: 8.1 -> 8.2
Date: Fri, 27 Jul 2018 15:02:27 +0000
Message-ID: <44151.c408445795@nixpkgs.nixlore.dev>
In-Reply-To: <44151@nixpkgs.nixlore.dev>
References: <44151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44151#issuecomment-408445795
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44151&attempt_id=fed65a2e-5d1e-44b2-bc68-0171e1cdbbc5)

Attempted: gcc8

Partial log (click to expand)
```
make[3]: *** [../../../gcc-8.2.0/libgcc/shared-object.mk:36: avx_savms64_s.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-gcc-8.2.0.drv-0/build/x86_64-apple-darwin/libgcc'
make[2]: *** [Makefile:16352: all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-gcc-8.2.0.drv-0/build'
make[1]: *** [Makefile:20872: stage1-bubble] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcc-8.2.0.drv-0/build'
make: *** [Makefile:21177: bootstrap] Error 2
builder for '/nix/store/7xyb0dchia8qc5x5i6hwvdvw25r4zs0r-gcc-8.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/9y8vlbn5ic0clk0a51ib0cn0g6dhggww-gcc-wrapper-8.2.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9y8vlbn5ic0clk0a51ib0cn0g6dhggww-gcc-wrapper-8.2.0.drv' failed
```
