From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ptask: remove usage of nonexistent function is_error
Date: Wed, 15 Aug 2018 09:05:18 +0000
Message-ID: <45051.c413138521@nixpkgs.nixlore.dev>
In-Reply-To: <45051@nixpkgs.nixlore.dev>
References: <45051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45051#issuecomment-413138521
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45051&attempt_id=9201079a-e476-4758-acd9-3f35a623f3b9)

Attempted: ptask

Partial log (click to expand)
```
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:471: ptask] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-ptask-1.0.0.drv-0/ptask-1.0.0/src'
make[2]: *** [Makefile:557: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-ptask-1.0.0.drv-0/ptask-1.0.0/src'
make[1]: *** [Makefile:485: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-ptask-1.0.0.drv-0/ptask-1.0.0'
make: *** [Makefile:384: all] Error 2
builder for '/nix/store/0bvfyr9dh1bch82vx2bg2965nyi7x1j4-ptask-1.0.0.drv' failed with exit code 2
error: build of '/nix/store/0bvfyr9dh1bch82vx2bg2965nyi7x1j4-ptask-1.0.0.drv' failed
```
