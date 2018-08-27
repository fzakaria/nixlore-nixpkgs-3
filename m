From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 19:18:09 +0000
Message-ID: <45679.c416337415@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416337415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=acc7ac69-984a-403b-b14c-033af78707ee)

Attempted: boost

Partial log (click to expand)
```
patching file boost/lockfree/spsc_queue.hpp
applying patch /nix/store/1cbws1f1ppqxi4h10p80biwpdklfnz2x-darwin-no-system-python.patch
patching file tools/build/src/tools/python.jam
configuring
fixing libtool script ./tools/build/src/engine/boehm_gc/ltmain.sh
configure flags: --prefix=/nix/store/4gb6199ys3rgp3an1pyviay05q6jjjc3-boost-1.67_0 --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --without-python --with-icu=/nix/store/gx085743laxybi80pjbggaq3lp8385vy-icu4c-59.1-dev --with-toolset=clang
error: unrecognized option: --without-python
Try `./bootstrap.sh --help' for more information.
builder for '/nix/store/i7n3727qndkrnkl9x19k58kglpsc87mf-boost-1.67_0.drv' failed with exit code 1
error: build of '/nix/store/i7n3727qndkrnkl9x19k58kglpsc87mf-boost-1.67_0.drv' failed
```
