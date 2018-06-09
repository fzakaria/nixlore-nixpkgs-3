From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb, mariadb.connector-c: fix source URLs
Date: Sat, 09 Jun 2018 22:41:50 +0000
Message-ID: <41767.c396003828@nixpkgs.nixlore.dev>
In-Reply-To: <41767@nixpkgs.nixlore.dev>
References: <41767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41767#issuecomment-396003828
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41767&attempt_id=4504d851-2fc9-4200-84dc-65e2265a00ae)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/mysql_install_db: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/wsrep_notify: interpreter directive changed from "/bin/sh -eu" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh -eu"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/binary-configure: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15...
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15
```
