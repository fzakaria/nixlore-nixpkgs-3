From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Fri, 03 Aug 2018 20:17:11 +0000
Message-ID: <44083.c410365086@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-410365086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=16a528c2-f436-44fa-9005-df48edff5cef)

Attempted: pkgsCross.raspberryPi.postgresql

The following builds were skipped because they don't evaluate on aarch64-linux: retroactively...

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5rg6p7bx4b2kac0bfrjdywrbxa2gw9wc-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
armv6l-unknown-linux-gnueabihf-strip is /nix/store/ifj1jyimlkxqg2s568nxqxix913cn3gy-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/5rg6p7bx4b2kac0bfrjdywrbxa2gw9wc-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/5rg6p7bx4b2kac0bfrjdywrbxa2gw9wc-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/hpq0cadkjl6rybklsb38x10ylzwzx91m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
gzipping man pages under /nix/store/hpq0cadkjl6rybklsb38x10ylzwzx91m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man/share/man/
armv6l-unknown-linux-gnueabihf-strip is /nix/store/ifj1jyimlkxqg2s568nxqxix913cn3gy-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/hpq0cadkjl6rybklsb38x10ylzwzx91m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
checking for references to /build in /nix/store/hpq0cadkjl6rybklsb38x10ylzwzx91m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man...
/nix/store/0sx9j5505xdj12bj0mszxml1sfr9z5gk-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf
```
