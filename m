From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: 2.6.0 -> 2.6.0 [stable backport]
Date: Fri, 30 Mar 2018 02:01:26 +0000
Message-ID: <38085.c377424315@nixpkgs.nixlore.dev>
In-Reply-To: <38085@nixpkgs.nixlore.dev>
References: <38085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38085#issuecomment-377424315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38085&attempt_id=44149638-2281-4572-9b91-2a1369c813f7)

Attempted: rivet

Partial log (click to expand)
```
[ 33%] Building CXX object lib/Object/CMakeFiles/LLVMObject.dir/Decompressor.cpp.o
[ 33%] Building CXX object lib/Object/CMakeFiles/LLVMObject.dir/ELF.cpp.o
[ 33%] Building CXX object lib/LTO/CMakeFiles/LLVMLTO.dir/LTOBackend.cpp.o
[ 33%] Building CXX object lib/LTO/CMakeFiles/LLVMLTO.dir/LTOModule.cpp.o
building of '/nix/store/qmjf4495x8fbnsr2qy6laxspgqv3y0mk-rustc-1.24.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ilbf5jp0avvn0w53j6q7vhkmcvhxgx56-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n7cb8kyw5hxk5g84jl4zq2173pkhlz23-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/habxhbb76c4kw4l0kabzrpd8raq3136r-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fryjjcn48d0s8dgf7pbzwk2b1jbz6jpr-rivet-2.6.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/fryjjcn48d0s8dgf7pbzwk2b1jbz6jpr-rivet-2.6.0.drv' failed
```
