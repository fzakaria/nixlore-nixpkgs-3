From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Wed, 01 Aug 2018 22:29:08 +0000
Message-ID: <44083.c409745822@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-409745822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=ee0a096b-7948-495b-b985-624f819f5746)

Attempted: pkgsCross.raspberryPi.postgresql

Partial log (click to expand)
```
checking for references to /build in /nix/store/m40d4gqyqpgxkdgd3lfnjz9fadl8ji27-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/mwxcfmfh3i0x33v9v56ya6aafgvclvx9-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
armv6l-unknown-linux-gnueabihf-strip is /nix/store/7az0hzy9vvnv4h0krlgckgpf9jrxyavc-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/mwxcfmfh3i0x33v9v56ya6aafgvclvx9-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/mwxcfmfh3i0x33v9v56ya6aafgvclvx9-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/h8bxz465vp74jmk489pv095q3pclbr2m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
gzipping man pages under /nix/store/h8bxz465vp74jmk489pv095q3pclbr2m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man/share/man/
armv6l-unknown-linux-gnueabihf-strip is /nix/store/7az0hzy9vvnv4h0krlgckgpf9jrxyavc-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/h8bxz465vp74jmk489pv095q3pclbr2m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
checking for references to /build in /nix/store/h8bxz465vp74jmk489pv095q3pclbr2m-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man...
```
