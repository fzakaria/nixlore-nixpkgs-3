From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten{,fastcomp}: -> 1.37.36
Date: Wed, 14 Mar 2018 20:53:57 +0000
Message-ID: <37022.c373171092@nixpkgs.nixlore.dev>
In-Reply-To: <37022@nixpkgs.nixlore.dev>
References: <37022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37022#issuecomment-373171092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37022&attempt_id=f3527801-9cc4-44db-a880-5ea05e2b280c)

Attempted: emscripten

Partial log (click to expand)
```
[ 91%] Building CXX object tools/clang/lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/CallAndMessageChecker.cpp.o
[ 91%] Building CXX object tools/clang/lib/StaticAnalyzer/Core/CMakeFiles/clangStaticAnalyzerCore.dir/CheckerRegistry.cpp.o
[ 91%] Building CXX object tools/clang/lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/CastSizeChecker.cpp.o
[ 91%] Building CXX object tools/clang/lib/StaticAnalyzer/Core/CMakeFiles/clangStaticAnalyzerCore.dir/CommonBugCategories.cpp.o
[ 91%] Building CXX object tools/clang/lib/StaticAnalyzer/Core/CMakeFiles/clangStaticAnalyzerCore.dir/ConstraintManager.cpp.o
building of '/nix/store/ggwhagayw06fjki531a1rs54p1vqrw69-emscripten-fastcomp-1.37.36.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/9msvfzci9qjf38p93z55l3dfv7pixf1z-emscripten-fastcomp-wrapper-1.37.36.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6lpqbnd3qjvr1b3gkz7aj80528z1gsy8-emscriptenfastcomp.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/j9x65llyhkric2lm4c0bc58gw3b0sn3m-emscripten-1.37.36.drv': 1 dependencies couldn't be built
error: build of '/nix/store/j9x65llyhkric2lm4c0bc58gw3b0sn3m-emscripten-1.37.36.drv' failed
```
