From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.16 -> 3.3.19
Date: Sat, 10 Nov 2018 19:31:41 +0000
Message-ID: <50202.c437613702@nixpkgs.nixlore.dev>
In-Reply-To: <50202@nixpkgs.nixlore.dev>
References: <50202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50202#issuecomment-437613702
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50202&attempt_id=cbb0ace7-3d7b-458b-8298-d912490e06f1)

Attempted: arangodb

Partial log (click to expand)
```
  TOUCH /build/source/build/3rdParty/V8/v5.7.492.77/x64.release/obj.target/src/v8.stamp
[ 28%] No install step for 'v8_build'
[ 28%] Completed 'v8_build'
[ 28%] Built target v8_build
Scanning dependencies of target arango_v8
[ 28%] Building CXX object lib/CMakeFiles/arango_v8.dir/V8/JSLoader.cpp.o
Scanning dependencies of target rocksdb
[ 28%] Building CXX object 3rdParty/rocksdb/v5.6.X/CMakeFiles/rocksdb.dir/cache/clock_cache.cc.o
building of '/nix/store/iarm0m8bxcysjvp3x7gpfglamk3cx37k-arangodb-3.3.19.drv' timed out after 1800 seconds
error: build of '/nix/store/iarm0m8bxcysjvp3x7gpfglamk3cx37k-arangodb-3.3.19.drv' failed
```
