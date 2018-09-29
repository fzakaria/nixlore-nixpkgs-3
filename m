From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.2.0 -> 0.3.0
Date: Sat, 29 Sep 2018 20:09:46 +0000
Message-ID: <47534.c425672419@nixpkgs.nixlore.dev>
In-Reply-To: <47534@nixpkgs.nixlore.dev>
References: <47534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47534#issuecomment-425672419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47534&attempt_id=65ee7d0d-8556-4279-a621-803532ecb10a)

Attempted: zig

Partial log (click to expand)
```
[ 68%] Building CXX object lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/UndefResultChecker.cpp.o
[ 68%] Building CXX object tools/extra/clang-tidy/android/CMakeFiles/clangTidyAndroidModule.dir/CloexecFopenCheck.cpp.o
[ 68%] Building CXX object lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/UndefinedArraySubscriptChecker.cpp.o
[ 68%] Building CXX object tools/extra/clang-tidy/android/CMakeFiles/clangTidyAndroidModule.dir/CloexecInotifyInit1Check.cpp.o
[ 68%] Building CXX object lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/UndefinedAssignmentChecker.cpp.o
[ 68%] Building CXX object tools/extra/clang-tidy/android/CMakeFiles/clangTidyAndroidModule.dir/CloexecInotifyInitCheck.cpp.o
[ 68%] Building CXX object lib/StaticAnalyzer/Checkers/CMakeFiles/clangStaticAnalyzerCheckers.dir/UninitializedObjectChecker.cpp.o
building of '/nix/store/fg57qk8hzwkcgvnma0b9gi3pfcm19mp6-clang-7.0.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/izzp9cjr3fh1z0zgwp4fjnv3g4kjxh1c-zig-0.3.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/izzp9cjr3fh1z0zgwp4fjnv3g4kjxh1c-zig-0.3.0.drv' failed
```
