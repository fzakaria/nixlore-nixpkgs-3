From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten{,fastcomp}: -> 1.37.36
Date: Wed, 14 Mar 2018 20:54:32 +0000
Message-ID: <37022.c373171234@nixpkgs.nixlore.dev>
In-Reply-To: <37022@nixpkgs.nixlore.dev>
References: <37022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37022#issuecomment-373171234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37022&attempt_id=e1c573a9-ecc1-493c-9dc5-3d2cc44a72e2)

Attempted: emscripten

Partial log (click to expand)
```
[ 96%] Building CXX object tools/clang/lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/StackAddrEscapeChecker.cpp.o
[ 96%] Linking CXX static library ../../../../../lib/libclangStaticAnalyzerCore.a
[ 96%] Built target clangStaticAnalyzerCore
[ 96%] Building CXX object tools/clang/lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/StdLibraryFunctionsChecker.cpp.o
[ 96%] Linking CXX static library ../../../../../lib/libclangStaticAnalyzerFrontend.a
building of ‘/nix/store/0w98a5w7rdxag7s1a8w6jxjqkvg1py5i-emscripten-fastcomp-1.37.36.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/90mn26csp1lljpkdw4a8cycjcjammpsq-emscripten-fastcomp-wrapper-1.37.36.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dd9knd9lpfqfiywj13rhzzi2f4rw2qmj-emscriptenfastcomp.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/08f7z1wbkxn8y8j3fa7l9yq8h3d7ylib-emscripten-1.37.36.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/08f7z1wbkxn8y8j3fa7l9yq8h3d7ylib-emscripten-1.37.36.drv’ failed
```
