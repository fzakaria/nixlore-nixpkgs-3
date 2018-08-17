From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.2.16 -> 10.2.17
Date: Fri, 17 Aug 2018 16:05:09 +0000
Message-ID: <45199.c413912648@nixpkgs.nixlore.dev>
In-Reply-To: <45199@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199#issuecomment-413912648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45199&attempt_id=8fef409d-d138-4774-9ce2-31b7ebaef86f)

Attempted: mariadb

Partial log (click to expand)
```
[ 78%] Building CXX object storage/perfschema/CMakeFiles/perfschema_embedded.dir/pfs_column_values.cc.o
[ 78%] Building CXX object storage/perfschema/CMakeFiles/perfschema_embedded.dir/pfs_con_slice.cc.o
[ 78%] Building CXX object storage/perfschema/CMakeFiles/perfschema_embedded.dir/pfs_defaults.cc.o
[ 78%] Building CXX object storage/perfschema/CMakeFiles/perfschema_embedded.dir/pfs_digest.cc.o
[ 78%] Linking CXX static library libpfs_server_stubs.a
[ 78%] Built target pfs_server_stubs
Scanning dependencies of target rocksdb_aux_lib
[ 78%] Building CXX object storage/rocksdb/CMakeFiles/rocksdb_aux_lib.dir/rdb_cf_options.cc.o
building of '/nix/store/f9f5iykgyq5vxjwxwy866h6lxzk3898c-mariadb-10.2.17.drv' timed out after 1800 seconds
error: build of '/nix/store/f9f5iykgyq5vxjwxwy866h6lxzk3898c-mariadb-10.2.17.drv' failed
```
