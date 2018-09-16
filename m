From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openspin: init at 2018-10-02
Date: Sun, 16 Sep 2018 17:51:37 +0000
Message-ID: <46753.c421803601@nixpkgs.nixlore.dev>
In-Reply-To: <46753@nixpkgs.nixlore.dev>
References: <46753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46753#issuecomment-421803601
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46753&attempt_id=6e50b7bf-3d10-41ca-aa81-ad33c3de0e2a)

Attempted: openspin

Partial log (click to expand)
```
make -C PropellerCompiler CROSS= BUILD=/private/tmp/nix-build-openspin-unstable-2018-02-26.drv-0/source/build/PropellerCompiler all
make[1]: Entering directory '/private/tmp/nix-build-openspin-unstable-2018-02-26.drv-0/source/PropellerCompiler'
mkdir -p /private/tmp/nix-build-openspin-unstable-2018-02-26.drv-0/source/build/PropellerCompiler
g++ -Wall -g -Wno-self-assign -o /private/tmp/nix-build-openspin-unstable-2018-02-26.drv-0/source/build/PropellerCompiler/BlockNestStackRoutines.o -c BlockNestStackRoutines.cpp
/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash: g++: command not found
make[1]: *** [Makefile:61: /private/tmp/nix-build-openspin-unstable-2018-02-26.drv-0/source/build/PropellerCompiler/BlockNestStackRoutines.o] Error 127
make[1]: Leaving directory '/private/tmp/nix-build-openspin-unstable-2018-02-26.drv-0/source/PropellerCompiler'
make: *** [Makefile:27: build/PropellerCompiler/libopenspin.a] Error 2
builder for '/nix/store/08y1hkh13qbyibaj7dkjq5ppggigxcql-openspin-unstable-2018-02-26.drv' failed with exit code 2
error: build of '/nix/store/08y1hkh13qbyibaj7dkjq5ppggigxcql-openspin-unstable-2018-02-26.drv' failed
```
