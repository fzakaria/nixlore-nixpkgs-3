From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb.connector-c: 2.3.6 -> 2.3.7
Date: Tue, 16 Oct 2018 06:34:00 +0000
Message-ID: <48078.c430117733@nixpkgs.nixlore.dev>
In-Reply-To: <48078@nixpkgs.nixlore.dev>
References: <48078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48078#issuecomment-430117733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48078&attempt_id=233b7350-2498-4b79-b0a6-b9da2b892129)

Attempted: mariadb.connector-c, unixODBCDrivers.mariadb

Partial log (click to expand)
```
-- Installing: /nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10/./share/doc/mariadb_connector_odbc/README
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10
shrinking /nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10/lib/libmaodbc.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10/lib
patching script interpreter paths in /nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10
checking for references to /build in /nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10...
/nix/store/wxqk754zwnxwhz03n8ycdbfp0kv0dh3d-mariadb-connector-c-2.3.7
/nix/store/l35s9126vdm7b5a9rw4jlsyirwgpgmfa-mariadb-connector-odbc-2.0.10
```
