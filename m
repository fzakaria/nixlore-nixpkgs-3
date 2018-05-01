From: "rszibele" <rszibele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unixODBCDrivers.mariadb: fix library file reference required for ODBC
Date: Tue, 01 May 2018 21:57:00 +0000
Message-ID: <39841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39841
X-GitHub-Login: rszibele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes bug https://github.com/NixOS/nixpkgs/issues/39835

###### Things done

- [x] Tested ODBC connection with my custom program on NixOS which is used in production.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39841
base-commit: 0a19162fa9a7713be7a62aca217ad9a16d82c308
