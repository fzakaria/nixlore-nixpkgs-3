From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Wed, 19 Sep 2018 13:50:45 +0000
Message-ID: <46888.c422811441@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-422811441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=a057d46a-dee8-47f4-b88f-e95be038136e)

Attempted: llvm_7, clang_7

Partial log (click to expand)
```
Scanning dependencies of target llvm-lto2
[ 81%] Building CXX object tools/llvm-lto2/CMakeFiles/llvm-lto2.dir/llvm-lto2.cpp.o
[ 81%] Building CXX object tools/llvm-cov/CMakeFiles/llvm-cov.dir/SourceCoverageViewHTML.cpp.o
[ 81%] Building CXX object tools/llvm-cov/CMakeFiles/llvm-cov.dir/SourceCoverageViewText.cpp.o
[ 81%] Linking CXX executable ../../bin/llvm-link
building of '/nix/store/6ycncinl0ha1n8wh38sa7c2bcpryq0jd-llvm-7.0.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/v0cirpskacgl9h4sw1xmj89c2w5akg3n-clang-7.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ndr27a6hfyi8z450v9px8byn5w3ghahf-compiler-rt-7.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kf3d03ys46gmj67yicmmjyyc6jkbfjji-clang-wrapper-7.0.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/6ycncinl0ha1n8wh38sa7c2bcpryq0jd-llvm-7.0.0.drv', '/nix/store/kf3d03ys46gmj67yicmmjyyc6jkbfjji-clang-wrapper-7.0.0.drv' failed
```
