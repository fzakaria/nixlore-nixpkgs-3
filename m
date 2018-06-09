From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 20:37:13 +0000
Message-ID: <41767.c395996932@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767#issuecomment-395996932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41767&attempt_id=71784d9d-2168-497f-b1d9-544ebcb1e8f9)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
shrinking /nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5/lib/mariadb/libmariadb.so.2
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5/lib  /nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5/bin
patching script interpreter paths in /nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5
checking for references to /build in /nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5...
'/nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5/bin/mysql_config' -> 'mariadb_config'
'/nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5/lib/mysql' -> 'mariadb'
'/nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5/include/mysql' -> 'mariadb'
/nix/store/zrms6aik39avgdv56rj25b37cwjzb77j-mariadb-10.2.15
/nix/store/xia4q9bcp9wx9fv6jjphdqs11qabpxak-mariadb-connector-c-2.3.5
```
