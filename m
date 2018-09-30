From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 30 Sep 2018 23:48:10 +0000
Message-ID: <46753.c425761474@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-425761474
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=64fb6797-a814-4e68-957d-93f3ddd94b04)

Attempted: openspin

Partial log (click to expand)
```
clang++ -Wall -g -Wno-self-assign -o build/pathentry.o -c SpinSource/pathentry.cpp
clang++ -o ./build/openspin -Wall -g -Wno-self-assign ./build/openspin.o ./build/pathentry.o ./build/PropellerCompiler/libopenspin.a
running tests
no check/test target in Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/19ay4jh8k6g8wic8ivwcdy4bjdzral66-openspin-unstable-2018-02-26/bin
patching script interpreter paths in /nix/store/19ay4jh8k6g8wic8ivwcdy4bjdzral66-openspin-unstable-2018-02-26
/nix/store/19ay4jh8k6g8wic8ivwcdy4bjdzral66-openspin-unstable-2018-02-26
```
