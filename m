From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.connector-c: 2.3.5 -> 2.3.6
Date: Mon, 11 Jun 2018 00:21:27 +0000
Message-ID: <41794.c396093898@nixpkgs.nixlore.dev>
In-Reply-To: <41794@nixpkgs.nixlore.dev>
References: <41794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41794#issuecomment-396093898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41794&attempt_id=236aabc2-ed41-43e6-8965-06f4b1e5cc29)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
shrinking /nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6/bin/mariadb_config
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6/lib  /nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6/bin
patching script interpreter paths in /nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6
checking for references to /build in /nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6...
'/nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6/bin/mysql_config' -> 'mariadb_config'
'/nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6/lib/mysql' -> 'mariadb'
'/nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6/include/mysql' -> 'mariadb'
/nix/store/926dql0lnvg8dd6dapjvhndhf4bv97ba-mariadb-10.2.15
/nix/store/k5i2cyf6sn9fk6ahg465vw81mzshc5rv-mariadb-connector-c-2.3.6
```
