From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MySQL / MariaDB not working anymore
Date: Thu, 17 Dec 2015 10:01:25 +0000
Message-ID: <11776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11776
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there

I just noticed that MySQL/MariaDB ist not working anymore in current master:

warning: the following units failed: mysql.service

```
● mysql.service - MySQL Server
   Loaded: loaded (/nix/store/8h3bvmrsr38xclqmc4w7kyz7i5xg64i7-unit-mysql.service/mysql.service; bad; vendor preset: enabled)
   Active: failed (Result: timeout) since Thu 2015-12-17 09:48:17 CET; 32ms ago
  Process: 7269 ExecStart=/nix/store/5d2a9df7k42hpra956zyjzq0kn6ic8s8-mariadb-10.1.9/bin/mysqld --defaults-extra-file=/nix/store/cydcdisc5q5rgzr1ianb5c2afkd7amx0-my.cnf --user=mysql --datadir=/var/mysql --basedir=/nix/store/5d2a9df7k42hpra956zyjzq0kn6ic8s8-mariadb-10.1.9 --pid-file=/run/mysqld/mysqld.pid (code=exited, status=1/FAILURE)
  Process: 7262 ExecStartPre=/nix/store/lmj6m2hh8gmmmckj5hid0f0b39qs1mzz-unit-script/bin/mysql-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 7269 (code=exited, status=1/FAILURE)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11776
