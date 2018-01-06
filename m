From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.11 -> 10.2.12
Date: Sat, 06 Jan 2018 17:15:07 +0000
Message-ID: <33513.r87080066@nixpkgs.nixlore.dev>
In-Reply-To: <33513@nixpkgs.nixlore.dev>
References: <33513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33513#pullrequestreview-87080066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
    ^~~~~~~~~
1 warning generated.
[ 95%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_derived.cc.o
[ 95%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_do.cc.o
[ 95%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_error.cc.o
[ 95%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_handler.cc.o
[ 95%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_get_diagnostics.cc.o
[ 95%] Building CXX object libmysqld/CMakeFiles/sql_embedded.dir/__/sql/sql_help.cc.o
building of ‘/nix/store/x83dn8wz71zs2r781wwv1grki50fngij-mariadb-10.2.12.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/x83dn8wz71zs2r781wwv1grki50fngij-mariadb-10.2.12.drv’ failed
```
