From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:05:56 +0000
Message-ID: <35581.c371783135@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371783135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=58af17f4-0f2c-433c-ac27-ede75bf21c76)

Partial log (click to expand)
```
      _lua_len in lbitlib-758eaa.o
      _luaL_tolstring in lbitlib-758eaa.o
      ...
  "_lua_typename", referenced from:
      _lua_len in lbitlib-758eaa.o
      _luaL_tolstring in lbitlib-758eaa.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/hi725lkrkymmbpss4k1sr7crv6cp0lkw-lua5.1-bit32-5.3.0.drv' failed with exit code 1
error: build of '/nix/store/hi725lkrkymmbpss4k1sr7crv6cp0lkw-lua5.1-bit32-5.3.0.drv' failed
```
