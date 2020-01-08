From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=8F=97=EF=B8=8F_=E2=9A=A0=EF=B8=8F_Hydra_database_mai?= =?utf-8?q?ntenance_will_stop_builds_on_2020-01-07.?=
Date: Wed, 08 Jan 2020 00:34:14 +0000
Message-ID: <77152.c571837298@nixpkgs.nixlore.dev>
In-Reply-To: <77152@nixpkgs.nixlore.dev>
References: <77152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77152#issuecomment-571837298
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@haumea:~]# zfs get used,logicalused,compressratio rpool/safe/postgres
NAME                 PROPERTY       VALUE  SOURCE
rpool/safe/postgres  used           173G   -
rpool/safe/postgres  logicalused    332G   -
rpool/safe/postgres  compressratio  1.93x  -
```
