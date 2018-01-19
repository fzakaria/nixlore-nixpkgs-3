From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akonadi: Fixes build
Date: Fri, 19 Jan 2018 09:12:30 +0000
Message-ID: <34038.c358908242@nixpkgs.nixlore.dev>
In-Reply-To: <34038@nixpkgs.nixlore.dev>
References: <34038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34038#issuecomment-358908242
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without I get the following error:
```
<command-line>:0:86: error: 'mysqld' was not declared in this scope
/tmp/nix-build-akonadi-17.12.1.drv-0/akonadi-17.12.1/src/server/storage/dbconfigmysql.cpp:104:33: note: in expansion of macro 'NIXPKGS_MYSQL_MYSQLD'
     mMysqldPath = QLatin1String(NIXPKGS_MYSQL_MYSQLD);
```
