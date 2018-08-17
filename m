From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mariadb: 10.2.16 -> 10.2.17
Date: Fri, 17 Aug 2018 07:25:16 +0000
Message-ID: <45199.c413781248@nixpkgs.nixlore.dev>
In-Reply-To: <45199@nixpkgs.nixlore.dev>
References: <45199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45199#issuecomment-413781248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45199&attempt_id=154484ca-249d-4296-9fd9-264def3766a4)

Attempted: mariadb

Partial log (click to expand)
```
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/bin/mysql_secure_installation: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/bin/msql2mysql: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/bin/mysql_install_db: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/share/mysql/wsrep_notify: interpreter directive changed from "/bin/sh -eu" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh -eu"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/share/mysql/binary-configure: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17...
/nix/store/7yy2gaw4r74va2jq9k764xfb93k9vxc1-mariadb-10.2.17
```
