From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: 0.174 -> 0.175
Date: Thu, 22 Nov 2018 01:04:25 +0000
Message-ID: <50797.c440874450@nixpkgs.nixlore.dev>
In-Reply-To: <50797@nixpkgs.nixlore.dev>
References: <50797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50797#issuecomment-440874450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50797&attempt_id=ca922cd7-ac58-45fc-ab58-06eeb7f9366a)

Attempted: linuxPackages_4_14.bpftrace

Partial log (click to expand)
```
[ 20%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/MachineIRBuilder.cpp.o
[ 20%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/LegalizerHelper.cpp.o
[ 20%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/Legalizer.cpp.o
[ 20%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/LegalizerInfo.cpp.o
[ 20%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/Localizer.cpp.o
[ 20%] Building CXX object lib/CodeGen/GlobalISel/CMakeFiles/LLVMGlobalISel.dir/RegBankSelect.cpp.o
building of '/nix/store/0d2s38g3dafqb4n18acgj7j39izb5mxy-llvm-5.0.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/0lps2cbyqn3700c3imip6gw0gqfa6ngx-clang-5.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5x1cgs9zxrmw9sm9qg12wb34cy37zvzr-bpftrace-unstable-2018-10-27.drv': 2 dependencies couldn't be built
error: build of '/nix/store/5x1cgs9zxrmw9sm9qg12wb34cy37zvzr-bpftrace-unstable-2018-10-27.drv' failed
```
