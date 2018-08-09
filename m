From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Thu, 09 Aug 2018 19:40:48 +0000
Message-ID: <44740.c411873344@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411873344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44740&attempt_id=d6a23f75-5082-457e-9dcf-1915008c9326)

Attempted: mysql57

Partial log (click to expand)
```
/nix/store/7n1skfpb9r509gd521mszg99a2djpz6y-mysql-5.7.23/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7n1skfpb9r509gd521mszg99a2djpz6y-mysql-5.7.23/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
/nix/store/7n1skfpb9r509gd521mszg99a2djpz6y-mysql-5.7.23/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/7n1skfpb9r509gd521mszg99a2djpz6y-mysql-5.7.23...
shrinking RPATHs of ELF executables and libraries in /nix/store/hwp9wr5a5c3vkgagar38b4p8yxymc9jq-mysql-5.7.23-static
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hwp9wr5a5c3vkgagar38b4p8yxymc9jq-mysql-5.7.23-static/lib
patching script interpreter paths in /nix/store/hwp9wr5a5c3vkgagar38b4p8yxymc9jq-mysql-5.7.23-static
checking for references to /build in /nix/store/hwp9wr5a5c3vkgagar38b4p8yxymc9jq-mysql-5.7.23-static...
/nix/store/7n1skfpb9r509gd521mszg99a2djpz6y-mysql-5.7.23
```
