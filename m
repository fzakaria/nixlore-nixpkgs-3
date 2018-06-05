From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.14 -> 10.2.15
Date: Tue, 05 Jun 2018 22:32:14 +0000
Message-ID: <41497.c394881537@nixpkgs.nixlore.dev>
In-Reply-To: <41497@nixpkgs.nixlore.dev>
References: <41497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41497#issuecomment-394881537
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41497&attempt_id=8e700da1-6340-4c08-9e1f-f071f5d55e38)

Attempted: mariadb

Partial log (click to expand)
```
[ 98%] Building CXX object storage/mroonga/CMakeFiles/mroonga.dir/lib/mrn_context_pool.cpp.o
[ 98%] Building CXX object storage/mroonga/CMakeFiles/mroonga.dir/lib/mrn_smart_bitmap.cpp.o
[ 98%] Building CXX object storage/mroonga/CMakeFiles/mroonga.dir/lib/mrn_operations.cpp.o
[ 98%] Building CXX object storage/mroonga/CMakeFiles/mroonga.dir/lib/mrn_table_fields_offset_mover.cpp.o
[ 98%] Building CXX object storage/mroonga/CMakeFiles/mroonga.dir/lib/mrn_operation.cpp.o
[ 98%] Building CXX object storage/mroonga/CMakeFiles/mroonga.dir/lib/mrn_count_skip_checker.cpp.o
[ 98%] Linking CXX shared module ha_mroonga.so
[ 98%] Built target mroonga
building of '/nix/store/p8cn06sllr5626ycb3pz9w15kw4vqrjn-mariadb-10.2.15.drv' timed out after 3600 seconds
error: build of '/nix/store/p8cn06sllr5626ycb3pz9w15kw4vqrjn-mariadb-10.2.15.drv' failed
```
