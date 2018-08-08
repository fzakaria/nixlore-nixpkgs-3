From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql57: 5.7.22 -> 5.7.23
Date: Wed, 08 Aug 2018 20:01:25 +0000
Message-ID: <44740.c411533460@nixpkgs.nixlore.dev>
In-Reply-To: <44740@nixpkgs.nixlore.dev>
References: <44740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44740#issuecomment-411533460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44740&attempt_id=1ffc918a-aad7-4480-a473-6aab4efe4392)

Attempted: mysql57

Partial log (click to expand)
```
/nix/store/qmg04sw8qxrq8fihvs84if36vd0qs8g5-mysql-5.7.23/bin/mysql_config: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qmg04sw8qxrq8fihvs84if36vd0qs8g5-mysql-5.7.23/share/mysql/mysql.server: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
/nix/store/qmg04sw8qxrq8fihvs84if36vd0qs8g5-mysql-5.7.23/share/mysql/mysqld_multi.server: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/qmg04sw8qxrq8fihvs84if36vd0qs8g5-mysql-5.7.23...
shrinking RPATHs of ELF executables and libraries in /nix/store/j0bsh7sy3ijgy5zkq4azzy10zhqhzans-mysql-5.7.23-static
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0bsh7sy3ijgy5zkq4azzy10zhqhzans-mysql-5.7.23-static/lib
patching script interpreter paths in /nix/store/j0bsh7sy3ijgy5zkq4azzy10zhqhzans-mysql-5.7.23-static
checking for references to /build in /nix/store/j0bsh7sy3ijgy5zkq4azzy10zhqhzans-mysql-5.7.23-static...
/nix/store/qmg04sw8qxrq8fihvs84if36vd0qs8g5-mysql-5.7.23
```
