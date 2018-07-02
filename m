From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 8.29 -> 8.30
Date: Mon, 02 Jul 2018 18:51:16 +0000
Message-ID: <42880.c401899418@nixpkgs.nixlore.dev>
In-Reply-To: <42880@nixpkgs.nixlore.dev>
References: <42880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42880#issuecomment-401899418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42880&attempt_id=b8bf61a0-a63b-48e1-a285-f278055f92f4)

Attempted: coreutils

Partial log (click to expand)
```
make[4]: Leaving directory '/build/coreutils-8.30'
make[3]: *** [Makefile:11960: check-TESTS] Error 2
make[3]: Leaving directory '/build/coreutils-8.30'
make[2]: *** [Makefile:12212: check-am] Error 2
make[2]: Leaving directory '/build/coreutils-8.30'
make[1]: *** [Makefile:11737: check-recursive] Error 1
make[1]: Leaving directory '/build/coreutils-8.30'
make: *** [Makefile:12214: check] Error 2
builder for '/nix/store/ll472da4kzi3qyjg4zf0lc2w0ich0358-coreutils-8.30.drv' failed with exit code 2
error: build of '/nix/store/ll472da4kzi3qyjg4zf0lc2w0ich0358-coreutils-8.30.drv' failed
```
