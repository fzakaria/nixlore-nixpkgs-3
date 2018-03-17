From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poco: 1.8.1 -> 1.9.0
Date: Sat, 17 Mar 2018 16:55:59 +0000
Message-ID: <37081.c373935422@nixpkgs.nixlore.dev>
In-Reply-To: <37081@nixpkgs.nixlore.dev>
References: <37081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37081#issuecomment-373935422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37081&attempt_id=59100565-2605-465f-9967-42ff97c44a9a)

Attempted: clickhouse

Partial log (click to expand)
```
[ 69%] Linking CXX executable siglongjmp
[ 69%] Built target siglongjmp
Scanning dependencies of target zstd_test
[ 69%] Building CXX object utils/compressor/CMakeFiles/zstd_test.dir/zstd_test.cpp.o
[ 70%] Linking CXX executable zstd_test
[ 70%] Built target zstd_test
Scanning dependencies of target clickhouse-compressor-lib
[ 71%] Building CXX object dbms/src/Server/CMakeFiles/clickhouse-compressor-lib.dir/Compressor.cpp.o
building of '/nix/store/9qiz0vyyvhfhrndd77dlbmxjcg58vhw0-clickhouse-1.1.54310.drv' timed out after 3600 seconds
error: build of '/nix/store/9qiz0vyyvhfhrndd77dlbmxjcg58vhw0-clickhouse-1.1.54310.drv' failed
```
