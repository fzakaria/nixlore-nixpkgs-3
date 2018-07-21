From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: get rid of composableDerivation
Date: Sat, 21 Jul 2018 16:48:05 +0000
Message-ID: <43900.c406809081@nixpkgs.nixlore.dev>
In-Reply-To: <43900@nixpkgs.nixlore.dev>
References: <43900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43900#issuecomment-406809081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43900&attempt_id=3ba3129c-1785-4b02-be85-fc2f102c9636)

Attempted: php

Partial log (click to expand)
```
checking for working memcmp... yes
checking for stdarg.h... (cached) yes
checking for MySQLi support... yes
checking whether to enable embedded MySQLi support... yes
checking for specified location of the MySQL UNIX socket... no
/nix/store/bpbar6w40yhb23whxr3b6jf8rjyb612c-mariadb-connector-c-2.3.6/bin/mysql_config: unrecognized option '--libmysqld-libs'
checking for mysql_set_server_option in -lmysqlclient... no
configure: error: wrong mysql library version or lib not found. Check config.log for more information.
builder for '/nix/store/2ghadwbvnypzkh5wdfw07624s6nz7v64-php-7.2.7.drv' failed with exit code 1
error: build of '/nix/store/2ghadwbvnypzkh5wdfw07624s6nz7v64-php-7.2.7.drv' failed
```
