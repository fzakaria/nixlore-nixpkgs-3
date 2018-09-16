From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 18:09:49 +0000
Message-ID: <46753.c421806275@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421806275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=38d7e891-b342-43f8-a609-ab2d0de1e135)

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
stripping (with command strip and flags -S) in /nix/store/r11icbadhi3i86877cbxam7mkgpfl1cq-openspin-2018-02-26/bin
patching script interpreter paths in /nix/store/r11icbadhi3i86877cbxam7mkgpfl1cq-openspin-2018-02-26
/nix/store/r11icbadhi3i86877cbxam7mkgpfl1cq-openspin-2018-02-26
```
