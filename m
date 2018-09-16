From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 17:57:54 +0000
Message-ID: <46753.c421804607@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421804607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=01698c1c-f656-492f-8a0d-a8f6436f8e96)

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
stripping (with command strip and flags -S) in /nix/store/m8xfkb5djjdf4x124sl9z76ixh0cs24m-openspin-unstable-2018-02-26/bin
patching script interpreter paths in /nix/store/m8xfkb5djjdf4x124sl9z76ixh0cs24m-openspin-unstable-2018-02-26
/nix/store/m8xfkb5djjdf4x124sl9z76ixh0cs24m-openspin-unstable-2018-02-26
```
