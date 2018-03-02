From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Fri, 02 Mar 2018 03:53:39 +0000
Message-ID: <35712.c369812596@nixpkgs.nixlore.dev>
In-Reply-To: <35712@nixpkgs.nixlore.dev>
References: <35712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35712#issuecomment-369812596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35712&attempt_id=ef89f38e-431c-49ae-87d9-1e2c7f82cb45)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash EXTENSION_DIR=\$\(out\)/lib/php/extensions
Installing shared extensions:     /nix/store/fkasprs0qz8q02bwww9jbbnnzwpd1s5k-php-couchbase-2.3.4/lib/php/extensions/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fkasprs0qz8q02bwww9jbbnnzwpd1s5k-php-couchbase-2.3.4
shrinking /nix/store/fkasprs0qz8q02bwww9jbbnnzwpd1s5k-php-couchbase-2.3.4/lib/php/extensions/couchbase.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fkasprs0qz8q02bwww9jbbnnzwpd1s5k-php-couchbase-2.3.4/lib
patching script interpreter paths in /nix/store/fkasprs0qz8q02bwww9jbbnnzwpd1s5k-php-couchbase-2.3.4
checking for references to /build in /nix/store/fkasprs0qz8q02bwww9jbbnnzwpd1s5k-php-couchbase-2.3.4...
[31;1merror:[0m build of '/nix/store/ajmkhqnd59qci7ivy79v0hllc5w5d9n5-lisp-pgloader-v3.4.1.drv', '/nix/store/bs4cl8br0qqdwcbxflb9f4h6ja7v1cga-php-spidermonkey-1.0.0.drv' failed
```
