From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.2.1 -> 18.2.2
Date: Fri, 05 Oct 2018 23:22:44 +0000
Message-ID: <47931.c427523773@nixpkgs.nixlore.dev>
In-Reply-To: <47931@nixpkgs.nixlore.dev>
References: <47931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47931#issuecomment-427523773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47931&attempt_id=69fb3b05-7670-4a9a-b2eb-c593c242811e)

Attempted: mesa

Partial log (click to expand)
```
[ 17%] Building CXX object lib/CodeGen/MIRParser/CMakeFiles/LLVMMIRParser.dir/MIRParser.cpp.o
[ 17%] Linking CXX static library ../../libLLVMMIRParser.a
[ 17%] Built target LLVMMIRParser
Scanning dependencies of target LLVMGlobalISel
[ 17%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/CallLowering.cpp.o
[ 17%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/GlobalISel.cpp.o
[ 18%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/IRTranslator.cpp.o
building of '/nix/store/5np06pi60ybyi5hg75id2iqn4lbhakfh-llvm-6.0.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wnwfqlkj1ghi07xjx04yl4g25729mfsa-mesa-noglu-18.2.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wnwfqlkj1ghi07xjx04yl4g25729mfsa-mesa-noglu-18.2.2.drv' failed
```
