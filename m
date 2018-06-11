From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.connector-c: 2.3.5 -> 2.3.6
Date: Mon, 11 Jun 2018 01:57:25 +0000
Message-ID: <41794.c396102315@nixpkgs.nixlore.dev>
In-Reply-To: <41794@nixpkgs.nixlore.dev>
References: <41794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41794#issuecomment-396102315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41794&attempt_id=57399c8a-db5b-4197-beec-97eb45b497e5)

Attempted: mariadb, mariadb.connector-c

Partial log (click to expand)
```
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/bin/mysql_install_db: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/wsrep_notify: interpreter directive changed from "/bin/sh -eu" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh -eu"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/binary-configure: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/252xdg4j71784qsxkq26kh97cbydn9pp-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15...
/nix/store/j4sd6l3x2wdyf8ks48vjh4n7rjxp7qjj-mariadb-10.2.15
/nix/store/4mkjahd32pgv2kd89lgd8q4dr725q5fa-mariadb-connector-c-2.3.6
```
