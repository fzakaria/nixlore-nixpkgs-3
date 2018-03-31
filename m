From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.5.0 -> 1.5.1
Date: Sat, 31 Mar 2018 00:41:09 +0000
Message-ID: <38156.c377652987@nixpkgs.nixlore.dev>
In-Reply-To: <38156@nixpkgs.nixlore.dev>
References: <38156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38156#issuecomment-377652987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38156&attempt_id=44f3a098-8492-4109-9741-994f273fec43)

Attempted: rofi

Partial log (click to expand)
```
[ 42%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachineLoopInfo.cpp.o
[ 42%] Building CXX object lib/CodeGen/CMakeFiles/LLVMCodeGen.dir/MachineModuleInfo.cpp.o
[ 42%] Building CXX object lib/ExecutionEngine/RuntimeDyld/CMakeFiles/LLVMRuntimeDyld.dir/RuntimeDyldChecker.cpp.o
[ 42%] Building CXX object lib/ExecutionEngine/Orc/CMakeFiles/LLVMOrcJIT.dir/OrcCBindings.cpp.o
[ 42%] Building CXX object lib/ExecutionEngine/RuntimeDyld/CMakeFiles/LLVMRuntimeDyld.dir/RuntimeDyldCOFF.cpp.o
building of '/nix/store/xf4jw7a54gn7dxry8qqgb8vp0llqc8pv-rustc-1.24.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/3ga07ndrczi8v8chj01hp74n8jfavs83-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sgn57njzs6p5cxilqsmrh0fy7pgijbwl-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i9r4nxic2qfzjngbppqlx59lwjvx4hii-rofi-1.5.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/i9r4nxic2qfzjngbppqlx59lwjvx4hii-rofi-1.5.1.drv' failed
```
