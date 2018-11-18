From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tome4: 1.5.5 -> 1.5.10
Date: Sun, 18 Nov 2018 07:09:10 +0000
Message-ID: <50547.c439672618@nixpkgs.nixlore.dev>
In-Reply-To: <50547@nixpkgs.nixlore.dev>
References: <50547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50547#issuecomment-439672618
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50547&attempt_id=64477d7b-f281-4d26-8a19-27fb5793a216)

Attempted: tome4

Partial log (click to expand)
```
configuring
../src/luajit2/src/lj_arch.h:55:2: error: #error "No support for this architecture (yet)"
 #error "No support for this architecture (yet)"
  ^~~~~
../src/luajit2/src/lj_arch.h:272:2: error: #error "No target architecture defined"
 #error "No target architecture defined"
  ^~~~~
/build/t-engine4-src-1.5.10/build/te4core.lua:215: Unsupported target architecture, use architecture agnostic lua with --lua=default
builder for '/nix/store/j97ba29j5dh3qzgin9myqjwrwi0h83qz-tome4-1.5.10.drv' failed with exit code 1
error: build of '/nix/store/j97ba29j5dh3qzgin9myqjwrwi0h83qz-tome4-1.5.10.drv' failed
```
