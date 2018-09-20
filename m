From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Thu, 20 Sep 2018 06:30:09 +0000
Message-ID: <46888.r157123162@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#pullrequestreview-157123162
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin clang build fails with

```
Scanning dependencies of target clangd
[ 98%] Building CXX object tools/extra/clangd/tool/CMakeFiles/clangd.dir/ClangdMain.cpp.o
[100%] Linking CXX executable ../../../../bin/clangd
ld: library not found for -latomic
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [tools/extra/clangd/tool/CMakeFiles/clangd.dir/build.make:109: bin/clangd] Error 1
make[1]: *** [CMakeFiles/Makefile2:8044: tools/extra/clangd/tool/CMakeFiles/clangd.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
```
