From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] llvm 6: init
Date: Thu, 01 Feb 2018 07:18:51 +0000
Message-ID: <34457.c362179615@nixpkgs.nixlore.dev>
In-Reply-To: <34457@nixpkgs.nixlore.dev>
References: <34457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34457#issuecomment-362179615
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34457&attempt_id=a94d88b3-201b-4eb2-b91e-5a0d67ff88b2)

Partial log (click to expand)
```
[ 40%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/AMDGPULibCalls.cpp.o
[ 40%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/AMDGPULibFunc.cpp.o
[ 40%] Building CXX object lib/Target/AMDGPU/CMakeFiles/LLVMAMDGPUCodeGen.dir/AMDGPULowerIntrinsics.cpp.o
building of ‘/nix/store/03ikphp5a22crk0m6vmy231ydwy8qpq1-llvm-6.0.0rc1.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/4w3r4s8s4yy93sd3745yy68xzx0n3h83-clang-6.0.0rc1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/77h0vadd54g207r22m5rjzqaapvsgbg4-clang-manpages-6.0.0rc1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/aaarl8abw7dz2lpj193wamv6s9hz16kg-lld-6.0.0rc1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/4cigd5f184c80nr3sdq7fyzfh383xk7v-clang-wrapper-6.0.0rc1.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/3w8gb4v5bia2wlg4c037cimk1lmssiyk-lldb-6.0.0rc1.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/3w8gb4v5bia2wlg4c037cimk1lmssiyk-lldb-6.0.0rc1.drv’, ‘/nix/store/4cigd5f184c80nr3sdq7fyzfh383xk7v-clang-wrapper-6.0.0rc1.drv’, ‘/nix/store/aaarl8abw7dz2lpj193wamv6s9hz16kg-lld-6.0.0rc1.drv’ failed
```
