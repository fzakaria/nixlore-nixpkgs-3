From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm7
Date: Sun, 23 Sep 2018 19:01:48 +0000
Message-ID: <46888.c423839429@nixpkgs.nixlore.dev>
In-Reply-To: <46888@nixpkgs.nixlore.dev>
References: <46888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46888#issuecomment-423839429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46888&attempt_id=ceb4eb91-0e12-4830-ba1b-87e951adee02)

Attempted: llvm_7

Partial log (click to expand)
```
[ 26%] Building CXX object lib/Linker/CMakeFiles/LLVMLinker.dir/LinkModules.cpp.o
[ 26%] Linking CXX static library ../libLLVMLinker.a
[ 26%] Built target LLVMLinker
Scanning dependencies of target LLVMAnalysis
[ 26%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasAnalysis.cpp.o
[ 26%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasAnalysisEvaluator.cpp.o
[ 27%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasAnalysisSummary.cpp.o
[ 27%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AliasSetTracker.cpp.o
building of '/nix/store/hx5hnigvmq1skcj3bzkwvpg3wmwp2nid-llvm-7.0.0.drv' timed out after 1800 seconds
error: build of '/nix/store/hx5hnigvmq1skcj3bzkwvpg3wmwp2nid-llvm-7.0.0.drv' failed
```
