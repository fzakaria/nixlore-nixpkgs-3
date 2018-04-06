From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Fri, 06 Apr 2018 21:36:28 +0000
Message-ID: <38528.c379389341@nixpkgs.nixlore.dev>
In-Reply-To: <38528@nixpkgs.nixlore.dev>
References: <38528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38528#issuecomment-379389341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38528&attempt_id=2198b371-645f-44d9-ac9f-401544a6b9bf)

Attempted: libedit

Partial log (click to expand)
```
[ 56%] Building CXX object lib/CodeGen/CMakeFiles/clangCodeGen.dir/MicrosoftCXXABI.cpp.o
[ 56%] Building CXX object lib/StaticAnalyzer/Core/CMakeFiles/clangStaticAnalyzerCore.dir/CheckerRegistry.cpp.o
[ 56%] Building CXX object lib/Sema/CMakeFiles/clangSema.dir/SemaTemplateDeduction.cpp.o
[ 56%] Building CXX object lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/CastToStructChecker.cpp.o
[ 56%] Building CXX object lib/StaticAnalyzer/Core/CMakeFiles/clangStaticAnalyzerCore.dir/CommonBugCategories.cpp.o
building of '/nix/store/zzsgfcnng1lrafi5sygb560a68r2l0h3-clang-5.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/7kz2h4b2l475bbyiq1xmzr7xgf15cjqf-clang-wrapper-5.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k523khxslphd5kw3bmp5f2r9hg3h6lwd-stdenv-darwin.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3yc5sn2fm87ydcnm96cpqyav733l49p7-libedit-20170329-3.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3yc5sn2fm87ydcnm96cpqyav733l49p7-libedit-20170329-3.1.drv' failed
```
