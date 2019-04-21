From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] deepin.deepin-manual: init at 2.0.19
Date: Sun, 21 Apr 2019 11:09:21 +0000
Message-ID: <59953.c485243287@nixpkgs.nixlore.dev>
In-Reply-To: <59953@nixpkgs.nixlore.dev>
References: <59953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59953#issuecomment-485243287
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building is failing with the messages:

```
[...]
Scanning dependencies of target update-search-db
[ 47%] Generating _update-search-db
/build/source/build
QSqlDatabase: QSQLITE driver not loaded
QSqlDatabase: available drivers:
Failed to open search db: "/build/source/build/src/search.db"
QSqlQuery::exec: database not open
[...]
-- Installing: /nix/store/fpyjyaqyn21s3bm5211zxbh1b54qbw2p-deepin-manual-2.0.19/share/deepin-manual/web_dist/qwebchannel.js
CMake Error at src/cmake_install.cmake:145 (file):
  file INSTALL cannot find "/build/source/build/src/search.db".
[...]
```
