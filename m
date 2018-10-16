From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.connector-c: 2.3.6 -> 2.3.7
Date: Tue, 16 Oct 2018 06:41:42 +0000
Message-ID: <48078.c430119336@nixpkgs.nixlore.dev>
In-Reply-To: <48078@nixpkgs.nixlore.dev>
References: <48078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48078#issuecomment-430119336
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48078&attempt_id=0cc74b8f-22df-443b-8d0b-aab15d9eeb8d)

Attempted: mariadb.connector-c, unixODBCDrivers.mariadb

Partial log (click to expand)
```
-- Installing: /nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10/./share/doc/mariadb_connector_odbc/README
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10
shrinking /nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10/lib/libmaodbc.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10/lib
patching script interpreter paths in /nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10
checking for references to /build in /nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10...
/nix/store/lq6phqlphz9247m53dq0wp1vs7amkr82-mariadb-connector-c-2.3.7
/nix/store/jy3yw172jygnlzfj0zz2371z8xz4amq8-mariadb-connector-odbc-2.0.10
```
