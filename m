From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: 10.2.15 -> 10.2.16
Date: Sun, 15 Jul 2018 22:32:10 +0000
Message-ID: <43582.c405123378@nixpkgs.nixlore.dev>
In-Reply-To: <43582@nixpkgs.nixlore.dev>
References: <43582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43582#issuecomment-405123378
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43582&attempt_id=1dbed1e4-e445-4d55-812b-6ee298198f08)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/bin/mysql_install_db: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/share/mysql/wsrep_notify: interpreter directive changed from "/bin/sh -eu" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh -eu"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/share/mysql/binary-configure: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16...
/nix/store/81qbcfdg9bky7m7i3j1wk8sfwd0vy00y-mariadb-10.2.16
```
