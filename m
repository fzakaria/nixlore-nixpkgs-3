From: "nomosyn" <nomosyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?error:_build_of_=E2=80=98/nix/store/sdpf9z3my5phzfn3czhk3p6j0xi?= =?utf-8?q?fb1c6-git-2.3.3.drv=E2=80=99_failed?=
Date: Sun, 22 Mar 2015 15:20:37 +0000
Message-ID: <6934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6934
X-GitHub-Login: nomosyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![capture d ecran 2015-03-20 a 19 44 18](https://cloud.githubusercontent.com/assets/2693150/6758603/8c764e60-cf39-11e4-9e8a-ecab4b2e8136.png)
- `NIX_PATH` points to a clone of `https://github.com/NixOS/nixpkgs.git` commit: 2d6566b
- did `$ nix-env -u`
- got the following:

```
[... lots of stuff ...]
building path(s) ‘/nix/store/h5q6lxsz8hxamrivxrdpadc5q528c3cz-libc++abi-3.6.0’
unpacking sources
unpacking source archive /nix/store/ay21kc17akv991dsaac0i5j0jpvlc522-libcxxabi-3.6.0.src.tar.xz
source root is libcxxabi-3.6.0.src
unpacking source archive /nix/store/4cvrfp8dcqfcqk3w7nkxpbbw0r735yv0-libcxx-3.6.0.src.tar.xz
unpacking source archive /nix/store/kpka13b52vj6kcnwnq5dcglr874cff0g-llvm-3.6.0.src.tar.xz
patching sources
configuring
fixing cmake files...
cmake flags: -DCMAKE_BUILD_TYPE=Release -DCMAKE_SKIP_BUILD_RPATH=ON -DCMAKE_INSTALL_PREFIX=/nix/store/h5q6lxsz8hxamrivxrdpadc5q528c3cz-libc++abi-3.6.0 -DLLVM_PATH=/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-libc++abi-3.6.0.drv-0/llvm-3.6.0.src -DLIBCXXABI_LIBCXX_INCLUDES=/private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-libc++abi-3.6.0.drv-0/libcxx-3.6.0.src/include 
CMake Error: CMake was unable to find a build program corresponding to "Unix Makefiles".  CMAKE_MAKE_PROGRAM is not set.  You probably need to select a different build tool.
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_C_COMPILER_ENV_VAR
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_C_COMPILER
CMake Error: Could not find cmake module file: /private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-libc++abi-3.6.0.drv-0/libcxxabi-3.6.0.src/build/CMakeFiles/2.8.12.2/CMakeCCompiler.cmake
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_CXX_COMPILER_ENV_VAR
CMake Error: Error required internal CMake variable not set, cmake may be not be built correctly.
Missing variable is:
CMAKE_CXX_COMPILER
CMake Error: Could not find cmake module file: /private/var/folders/m2/57v_0k5n2fj4wsrn72_pptn40000gn/T/nix-build-libc++abi-3.6.0.drv-0/libcxxabi-3.6.0.src/build/CMakeFiles/2.8.12.2/CMakeCXXCompiler.cmake
CMake Error: CMAKE_C_COMPILER not set, after EnableLanguage
CMake Error: CMAKE_CXX_COMPILER not set, after EnableLanguage
-- Configuring incomplete, errors occurred!
builder for ‘/nix/store/iigqqfzvqhdn0dpap8ka8rhifdyprd9w-libc++abi-3.6.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/59h9midlzn778knjbh80ni9i5jrd4n05-cctools-port-862.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kl1jgvc561p4ix8y0qkbbp45v7yyp26q-libc++-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c279lyjprxgmrgmzwy31jv8j6zyyjaza-clang-wrapper-wrapper-3.6.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wlzi467i3rz009qp9m9rgpcq7sb0ysjm-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/sdpf9z3my5phzfn3czhk3p6j0xifb1c6-git-2.3.3.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/sdpf9z3my5phzfn3czhk3p6j0xifb1c6-git-2.3.3.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6934
