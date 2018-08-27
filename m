From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: explicitly disable of python
Date: Mon, 27 Aug 2018 19:28:54 +0000
Message-ID: <45679.c416340378@nixpkgs.nixlore.dev>
In-Reply-To: <45679@nixpkgs.nixlore.dev>
References: <45679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45679#issuecomment-416340378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45679&attempt_id=b7d5646e-67c9-422a-95ea-d2396e170a94)

Attempted: boost162

Partial log (click to expand)
```
source root is boost_1_62_0
setting SOURCE_DATE_EPOCH to timestamp 1474470023 of file boost_1_62_0/libs/libraries.htm
patching sources
configuring
fixing libtool script ./tools/build/src/engine/boehm_gc/ltmain.sh
configure flags: --prefix=/nix/store/7fp4x12fqhalny5wqwgzb4kilx5iw4hl-boost-1.62.0 --includedir=\$\(dev\)/include --libdir=\$\(out\)/lib --without-python --with-icu=/nix/store/bsmb0rgkcyasb0zm13l9kz741dqwqda8-icu4c-59.1-dev
error: unrecognized option: --without-python
Try `./bootstrap.sh --help' for more information.
builder for '/nix/store/99p32q7h6mgrrf84m1d72khr00xy0vrc-boost-1.62.0.drv' failed with exit code 1
error: build of '/nix/store/99p32q7h6mgrrf84m1d72khr00xy0vrc-boost-1.62.0.drv' failed
```
