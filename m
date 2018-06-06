From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.14 -> 10.2.15
Date: Wed, 06 Jun 2018 00:26:09 +0000
Message-ID: <41497.c394901750@nixpkgs.nixlore.dev>
In-Reply-To: <41497@nixpkgs.nixlore.dev>
References: <41497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41497#issuecomment-394901750
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41497&attempt_id=912a27e3-617e-4fc5-81b5-8bfa8f3f1498)

Attempted: mariadb

Partial log (click to expand)
```
Scanning dependencies of target udf_example
[ 91%] Building C object sql/CMakeFiles/udf_example.dir/udf_example.c.o
[ 92%] Linking C shared module udf_example.so
[ 92%] Built target udf_example
Scanning dependencies of target partition_embedded
[ 92%] Building CXX object sql/CMakeFiles/partition_embedded.dir/ha_partition.cc.o
[ 92%] Linking CXX static library libpartition_embedded.a
[ 92%] Built target partition_embedded
building of '/nix/store/z06rx6f0vlavbw2sfs7m4zzw6hd1hqgm-mariadb-10.2.15.drv' timed out after 1800 seconds
error: build of '/nix/store/z06rx6f0vlavbw2sfs7m4zzw6hd1hqgm-mariadb-10.2.15.drv' failed
```
