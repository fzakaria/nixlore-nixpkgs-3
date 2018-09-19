From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Wed, 19 Sep 2018 03:11:06 +0000
Message-ID: <46753.c422634883@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-422634883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=d18f422a-f379-4915-9297-e6ac9bf47560)

Attempted: openspin

Partial log (click to expand)
```
clang++ -Wall -g -Wno-self-assign -o build/pathentry.o -c SpinSource/pathentry.cpp
clang++ -o ./build/openspin -Wall -g -Wno-self-assign ./build/openspin.o ./build/pathentry.o ./build/PropellerCompiler/libopenspin.a
running tests
no check/test target in Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bms03cqk7a6knk44h5xs7qlbydcs062d-openspin-unstable-2018-02-26/bin
patching script interpreter paths in /nix/store/bms03cqk7a6knk44h5xs7qlbydcs062d-openspin-unstable-2018-02-26
/nix/store/bms03cqk7a6knk44h5xs7qlbydcs062d-openspin-unstable-2018-02-26
```
