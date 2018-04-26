From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: 7.2.4 -> 7.2.5
Date: Thu, 26 Apr 2018 20:14:29 +0000
Message-ID: <39528.c384774664@nixpkgs.nixlore.dev>
In-Reply-To: <39528@nixpkgs.nixlore.dev>
References: <39528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39528#issuecomment-384774664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39528&attempt_id=771b3256-8424-42fc-a3c8-ff20b3bd0c0e)

Attempted: hhvm

Partial log (click to expand)
```
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/licm.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/irlower.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/irlower-surprise.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/irlower-type.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/irlower-string.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/mutation.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/native-calls.cpp.o
[ 75%] Building CXX object hphp/runtime/CMakeFiles/hphp_runtime_static.dir/vm/jit/normalized-instruction.cpp.o
building of '/nix/store/7b2cqv08r6r0l51xaiwxm2351aws6grp-hhvm-3.23.2.drv' timed out after 4000 seconds
error: build of '/nix/store/7b2cqv08r6r0l51xaiwxm2351aws6grp-hhvm-3.23.2.drv' failed
```
