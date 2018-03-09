From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:49:04 +0000
Message-ID: <35581.c371779517@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371779517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=6863718a-f357-4cfc-9e61-80e9a303fcd6)

Partial log (click to expand)
```
      _b_or in lbitlib-58081f.o
      _b_xor in lbitlib-58081f.o
      _b_extract in lbitlib-58081f.o
      _b_lrot in lbitlib-58081f.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/fzy8qwxi5p892na23f76ddz5l2l7l31s-lua5.2-bit32-5.3.0.drv' failed with exit code 1
cannot build derivation '/nix/store/92m51g0pp0zwml1i9vwj0bywmj9xapjy-lua5.2-posix-34.0.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/92m51g0pp0zwml1i9vwj0bywmj9xapjy-lua5.2-posix-34.0.4.drv' failed
```
