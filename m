From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mysql55: 5.5.58 -> 5.5.60; mysql57: 5.7.20 -> 5.7.22
Date: Tue, 29 May 2018 12:42:44 +0000
Message-ID: <41206.c392761925@nixpkgs.nixlore.dev>
In-Reply-To: <41206@nixpkgs.nixlore.dev>
References: <41206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41206#issuecomment-392761925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41206&attempt_id=8defef4d-3ebe-4206-afcb-c17e7c8e34b5)

Attempted: mysql55, mysql57, libmysqlconnectorcpp

Partial log (click to expand)
```
-- Installing: /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9/include/mysql_driver.h
-- Installing: /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9/include/mysql_error.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9
shrinking /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9/lib/libmysqlcppconn.so.7.1.1.9
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9/lib
patching script interpreter paths in /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9
checking for references to /build in /nix/store/9603gckjdjyqny9rj49win4kni0w5ks8-libmysqlconnectorcpp-1.1.9...
[31;1merror:[0m build of '/nix/store/2qrw4hbs8790g0m0vnvvybf49c7sjg4i-mysql-5.5.60.drv' failed
```
