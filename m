From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.11 -> 10.2.12
Date: Sat, 06 Jan 2018 17:15:14 +0000
Message-ID: <33513.r87080068@nixpkgs.nixlore.dev>
In-Reply-To: <33513@nixpkgs.nixlore.dev>
References: <33513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33513#pullrequestreview-87080068
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
[ 77%] Built target myisammrg_embedded
[ 77%] Building CXX object storage/oqgraph/CMakeFiles/oqgraph.dir/graphcore-graph.cc.o
[ 77%] Building CXX object storage/oqgraph/CMakeFiles/oqgraph.dir/oqgraph_shim.cc.o
[ 77%] Building CXX object storage/oqgraph/CMakeFiles/oqgraph.dir/oqgraph_thunk.cc.o
[ 77%] Building CXX object storage/oqgraph/CMakeFiles/oqgraph.dir/oqgraph_judy.cc.o
Scanning dependencies of target perfschema_embedded
[ 77%] Building CXX object storage/perfschema/CMakeFiles/perfschema_embedded.dir/cursor_by_account.cc.o
[ 77%] Building CXX object storage/perfschema/CMakeFiles/perfschema_embedded.dir/cursor_by_host.cc.o
building of ‘/nix/store/n0xcbxxr1vmvjxj5l498kagp74nrfqdh-mariadb-10.2.12.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/n0xcbxxr1vmvjxj5l498kagp74nrfqdh-mariadb-10.2.12.drv’ failed
```
