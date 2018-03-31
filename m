From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift: 4.0.3 -> 4.1
Date: Sat, 31 Mar 2018 07:14:03 +0000
Message-ID: <38172.c377672522@nixpkgs.nixlore.dev>
In-Reply-To: <38172@nixpkgs.nixlore.dev>
References: <38172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38172#issuecomment-377672522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38172&attempt_id=a24f7b73-22c0-4c2f-9ba1-74341bf07f6f)

Attempted: swift

Partial log (click to expand)
```
[93/107] Building CXX object unittests/BuildSystem/CMakeFiles/BuildSystemTests.dir/BuildSystemTaskTests.cpp.o
[94/107] Building CXX object lib/Core/CMakeFiles/llbuildCore.dir/BuildEngine.cpp.o
[95/107] Linking CXX static library lib/libllbuildCore.a
[96/107] Building CXX object lib/BuildSystem/CMakeFiles/llbuildBuildSystem.dir/BuildSystem.cpp.o
[97/107] Linking CXX static library lib/libllbuildBuildSystem.a
[98/107] Linking CXX shared library lib/libllbuild.so
[99/107] Linking CXX executable bin/swift-build-tool
[100/107] Linking CXX executable bin/llbuild
building of '/nix/store/20nab9pv6didfgc8bhpw1k4w4kc50mg2-swift-4.1.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/20nab9pv6didfgc8bhpw1k4w4kc50mg2-swift-4.1.drv' failed
```
