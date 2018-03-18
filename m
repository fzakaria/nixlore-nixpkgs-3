From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luakit: init at 2018.08.10
Date: Sun, 18 Mar 2018 15:45:46 +0000
Message-ID: <37312.c374009500@nixpkgs.nixlore.dev>
In-Reply-To: <37312@nixpkgs.nixlore.dev>
References: <37312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37312#issuecomment-374009500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37312&attempt_id=ea0b832a-faf7-4e2d-9097-86763352e34b)

Attempted: luakit

Partial log (click to expand)
```
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGInPlaceAbstractState.cpp.o
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGInferredTypeCheck.cpp.o
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGInsertionSet.cpp.o
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGIntegerCheckCombiningPhase.cpp.o
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGIntegerRangeOptimizationPhase.cpp.o
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGInvalidationPointInjectionPhase.cpp.o
[  8%] Building CXX object Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/dfg/DFGJITCode.cpp.o
building of '/nix/store/jpv973yg03pg27dwk9ppf403732588m9-webkitgtk-2.18.6.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6xa97dhx66vbl821scvdnrrcq27k9cg7-luakit-2017.08.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6xa97dhx66vbl821scvdnrrcq27k9cg7-luakit-2017.08.10.drv' failed
```
