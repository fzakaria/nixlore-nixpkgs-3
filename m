From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.15 -> 10.2.16
Date: Sun, 15 Jul 2018 22:32:09 +0000
Message-ID: <43582.c405123373@nixpkgs.nixlore.dev>
In-Reply-To: <43582@nixpkgs.nixlore.dev>
References: <43582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43582#issuecomment-405123373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43582&attempt_id=67543596-6266-441a-8b8b-bd723028c006)

Attempted: mariadb

Partial log (click to expand)
```
[ 98%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_type.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/table_cache.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/mf_iocache_encr.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/item_inetfunc.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/wsrep_dummy.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/encryption.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/item_windowfunc.cc.o
[ 99%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_window.cc.o
building of '/nix/store/m973h1qwnaqxfvi9r5zppcnfckz45zdb-mariadb-10.2.16.drv' timed out after 1800 seconds
[31;1merror:[0m build of '/nix/store/m973h1qwnaqxfvi9r5zppcnfckz45zdb-mariadb-10.2.16.drv' failed
```
