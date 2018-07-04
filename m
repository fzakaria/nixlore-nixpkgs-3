From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Darwin stdenv tweaks
Date: Wed, 04 Jul 2018 19:47:18 +0000
Message-ID: <43040.c402549559@nixpkgs.nixlore.dev>
In-Reply-To: <43040@nixpkgs.nixlore.dev>
References: <43040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43040#issuecomment-402549559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43040&attempt_id=5331d125-af46-457b-84f6-292164c774dd)

Attempted: libuv

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.security_tool

Partial log (click to expand)
```
FAIL: test/run-tests
======================================================
1 of 1 test failed
Please report to https://github.com/libuv/libuv/issues
======================================================
make[1]: *** [Makefile:4847: check-TESTS] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:5107: check-am] Error 2
builder for '/nix/store/v1b4kqsrx7zhsizd03ghshgry1zkcz8w-libuv-1.21.0.drv' failed with exit code 2
error: build of '/nix/store/v1b4kqsrx7zhsizd03ghshgry1zkcz8w-libuv-1.21.0.drv' failed
```
