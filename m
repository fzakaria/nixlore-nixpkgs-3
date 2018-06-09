From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 20:35:47 +0000
Message-ID: <41767.c395996853@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767#issuecomment-395996853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41767&attempt_id=c83c808d-2d78-4661-9c85-2dd20fd11ac1)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
shrinking /nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5/lib/plugin/mysql_clear_password.so
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5/lib  /nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5/bin
patching script interpreter paths in /nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5
checking for references to /build in /nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5...
'/nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5/bin/mysql_config' -> 'mariadb_config'
'/nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5/lib/mysql' -> 'mariadb'
'/nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5/include/mysql' -> 'mariadb'
/nix/store/5b7r3sgd95hahw3hgm22ib1i4ff4f9s0-mariadb-10.2.15
/nix/store/w87gp1mb6ww0zmgpji1fqqv7s85av93d-mariadb-connector-c-2.3.5
```
