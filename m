From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 19:18:03 +0000
Message-ID: <45679.c416337388@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416337388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=7c485368-0847-4b1a-bee1-547fd231da06)

Attempted: boost

Partial log (click to expand)
```
patching sources
applying patch /nix/store/grg7n62aznizximhnbyv07y6270xpvc5-12726cda009a855073b9bedbdce57b6ce7763da2.patch
patching file boost/lockfree/spsc_queue.hpp
configuring
fixing libtool script ./tools/build/src/engine/boehm_gc/ltmain.sh
configure flags: --prefix=/nix/store/hs3n5cm48kps18a7knl04qg4ja2bi91i-boost-1.67_0 --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --without-python --with-icu=/nix/store/bsmb0rgkcyasb0zm13l9kz741dqwqda8-icu4c-59.1-dev
error: unrecognized option: --without-python
Try `./bootstrap.sh --help' for more information.
builder for '/nix/store/hvc5959gpj9nrkk1728sjcrwj1fzdrlh-boost-1.67_0.drv' failed with exit code 1
error: build of '/nix/store/hvc5959gpj9nrkk1728sjcrwj1fzdrlh-boost-1.67_0.drv' failed
```
