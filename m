From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 19:27:51 +0000
Message-ID: <45679.c416340081@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416340081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=de62b962-544d-40bf-bd61-ccb636dff65f)

Attempted: boost162

Partial log (click to expand)
```
patching file tools/build/src/tools/python.jam
Hunk #1 succeeded at 423 (offset -5 lines).
Hunk #2 succeeded at 844 (offset -40 lines).
configuring
fixing libtool script ./tools/build/src/engine/boehm_gc/ltmain.sh
configure flags: --prefix=/nix/store/my6md8hj142xkjf8pkdb69k9xy6bm32m-boost-1.62.0 --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --without-python --with-icu=/nix/store/gx085743laxybi80pjbggaq3lp8385vy-icu4c-59.1-dev --with-toolset=clang
error: unrecognized option: --without-python
Try `./bootstrap.sh --help' for more information.
builder for '/nix/store/z2kp6zh745v7yvxwhxnhbdh39ps1qk5s-boost-1.62.0.drv' failed with exit code 1
error: build of '/nix/store/z2kp6zh745v7yvxwhxnhbdh39ps1qk5s-boost-1.62.0.drv' failed
```
