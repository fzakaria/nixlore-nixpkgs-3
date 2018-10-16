From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cquery: 2018-08-08 -> 2018-10-14 (llvm6 -> llvm7)
Date: Tue, 16 Oct 2018 23:34:59 +0000
Message-ID: <48580.c430437473@nixpkgs.nixlore.dev>
In-Reply-To: <48580@nixpkgs.nixlore.dev>
References: <48580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48580#issuecomment-430437473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48580&attempt_id=6911d22d-700f-415a-b4fe-d0620e04e492)

Attempted: cquery

Partial log (click to expand)
```
[ 75%] Building CXX object tools/extra/clang-tidy/google/CMakeFiles/clangTidyGoogleModule.dir/ExplicitMakePairCheck.cpp.o
[ 75%] Building CXX object tools/extra/clang-tidy/google/CMakeFiles/clangTidyGoogleModule.dir/GlobalNamesInHeadersCheck.cpp.o
[ 75%] Building CXX object tools/extra/clang-tidy/google/CMakeFiles/clangTidyGoogleModule.dir/GlobalVariableDeclarationCheck.cpp.o
[ 75%] Building CXX object tools/extra/clang-tidy/google/CMakeFiles/clangTidyGoogleModule.dir/GoogleTidyModule.cpp.o
[ 75%] Building CXX object tools/extra/clang-tidy/google/CMakeFiles/clangTidyGoogleModule.dir/IntegerTypesCheck.cpp.o
building of '/nix/store/8hiikb91833ks5d2gly9wgr611k5vbaz-clang-7.0.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ab4h6xysl05rfffl969nbr28xgvwprjf-clang-wrapper-7.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xms97g1g5hn7y0brj5q3rjd7v7nmyvdh-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7wpxjkq7d4jbs04nkhd66h65nclx2a0b-cquery-2018-10-14.drv': 3 dependencies couldn't be built
error: build of '/nix/store/7wpxjkq7d4jbs04nkhd66h65nclx2a0b-cquery-2018-10-14.drv' failed
```
