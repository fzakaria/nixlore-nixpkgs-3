From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Wed, 01 Aug 2018 23:18:29 +0000
Message-ID: <44083.c409756078@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-409756078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=fee5e7c3-997a-4d44-952d-4747cb532b3f)

Attempted: pkgsCross.raspberryPi.postgresql

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/h0hchb9rw4ji5sfyzjpji6yccvcgl489-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
armv6l-unknown-linux-gnueabihf-strip is /nix/store/ifj1jyimlkxqg2s568nxqxix913cn3gy-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/h0hchb9rw4ji5sfyzjpji6yccvcgl489-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/h0hchb9rw4ji5sfyzjpji6yccvcgl489-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bq6p2bjp5zl5q2v54rfcc0n5y3hccl50-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
gzipping man pages under /nix/store/bq6p2bjp5zl5q2v54rfcc0n5y3hccl50-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man/share/man/
armv6l-unknown-linux-gnueabihf-strip is /nix/store/ifj1jyimlkxqg2s568nxqxix913cn3gy-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/bq6p2bjp5zl5q2v54rfcc0n5y3hccl50-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
checking for references to /build in /nix/store/bq6p2bjp5zl5q2v54rfcc0n5y3hccl50-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man...
/nix/store/y29a5rbaaj4yk6lbnzd3r6dp8q8af8by-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf
```
