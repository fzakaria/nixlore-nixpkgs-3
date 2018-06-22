From: "TealG" <TealG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mariadb: incorrect rcmysql symlink
Date: Fri, 22 Jun 2018 14:05:31 +0000
Message-ID: <42375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42375
X-GitHub-Login: TealG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `mariadb-10.1.*` packages have an incorrect symlink installed:

`bin/rcmysql` points to a non-existing `etc/mysql/init.d/mysql`
instead of the correct `../etc/mysql/init.d/mysql`

Tested on x86_64-linux with mariadb versions between 10.1.16 and 10.1.21, the issue exists for all of these

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42375
