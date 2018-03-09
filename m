From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:58:16 +0000
Message-ID: <35581.c371781507@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371781507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=9eb32d6b-75e2-4722-98f6-4434469afcda)

Partial log (click to expand)
```
      _b_not in lbitlib-493e8d.o
      _b_or in lbitlib-493e8d.o
      _b_xor in lbitlib-493e8d.o
      _b_extract in lbitlib-493e8d.o
      _b_lrot in lbitlib-493e8d.o
      ...
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
builder for '/nix/store/x2hagznvi99dbcqf51hv1ma7z5i7ywq4-lua5.2-bit32-5.3.0.drv' failed with exit code 1
error: build of '/nix/store/x2hagznvi99dbcqf51hv1ma7z5i7ywq4-lua5.2-bit32-5.3.0.drv' failed
```
