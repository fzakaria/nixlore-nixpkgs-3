From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 1.0.0 -> 1.0.1
Date: Thu, 11 Oct 2018 13:08:12 +0000
Message-ID: <48191.c428948340@nixpkgs.nixlore.dev>
In-Reply-To: <48191@nixpkgs.nixlore.dev>
References: <48191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48191#issuecomment-428948340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48191&attempt_id=2b5996c1-bf16-455f-8ea6-654f4ee9bff4)

Attempted: julia

Partial log (click to expand)
```
   [6] collect(::Base.Generator{Array{Symbol,1},Base.Distributed.##153#154}) at ./array.jl:470
   [7] collect(::Base.Generator{Array{Symbol,1},Base.Distributed.##153#154}) at ./array.jl:471
  while loading /build/source/test/linalg/arnoldi.jl, in expression starting on line 130
ERROR: LoadError: Test run finished with errors
while loading /build/source/test/runtests.jl, in expression starting on line 29
make[1]: *** [Makefile:18: all] Error 1
make[1]: Leaving directory '/build/source/test'
make: *** [Makefile:603: testall] Error 2
builder for '/nix/store/49jhy1d3dnfi354i8bln1gg4nf5cciiw-julia-0.6.4.drv' failed with exit code 2
error: build of '/nix/store/49jhy1d3dnfi354i8bln1gg4nf5cciiw-julia-0.6.4.drv' failed
```
