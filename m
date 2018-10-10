From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Wed, 10 Oct 2018 22:23:57 +0000
Message-ID: <48180.c428754005@nixpkgs.nixlore.dev>
In-Reply-To: <48180@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#issuecomment-428754005
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48180&attempt_id=353c1c95-c441-4d67-a719-6205825520d7)

Attempted: retdec

Partial log (click to expand)
```
[ 53%] Linking CXX static library libretdec-dwarfparser.a
[ 53%] Built target retdec-dwarfparser
Scanning dependencies of target retdec-rtti-finder
[ 53%] Building CXX object src/rtti-finder/CMakeFiles/retdec-rtti-finder.dir/rtti/rtti_gcc_parser.cpp.o
[ 53%] Building CXX object src/rtti-finder/CMakeFiles/retdec-rtti-finder.dir/rtti/rtti_msvc_parser.cpp.o
[ 53%] Building CXX object src/llvmir2hll/CMakeFiles/retdec-llvmir2hll.dir/optimizer/optimizers/dead_code_optimizer.cpp.o
[ 54%] Building CXX object src/rtti-finder/CMakeFiles/retdec-rtti-finder.dir/vtable/vtable_finder.cpp.o
[ 54%] Building CXX object src/llvmir2hll/CMakeFiles/retdec-llvmir2hll.dir/optimizer/optimizers/dead_local_assign_optimizer.cpp.o
building of '/nix/store/vwf4xmsw23rm5s8cqcxcf0r9vz6x9xcy-retdec-3.2.drv' timed out after 1800 seconds
error: build of '/nix/store/vwf4xmsw23rm5s8cqcxcf0r9vz6x9xcy-retdec-3.2.drv' failed
```
