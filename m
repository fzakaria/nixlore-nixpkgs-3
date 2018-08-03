From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Allow postgresql to cross compile
Date: Fri, 03 Aug 2018 19:12:04 +0000
Message-ID: <44083.c410349368@nixpkgs.nixlore.dev>
In-Reply-To: <44083@nixpkgs.nixlore.dev>
References: <44083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44083#issuecomment-410349368
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44083&attempt_id=182c1962-d281-4358-b304-f392790c11f9)

Attempted: pkgsCross.raspberryPi.postgresql

The following builds were skipped because they don't evaluate on x86_64-linux: retroactively...

Partial log (click to expand)
```
checking for references to /tmp/nix-build-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf.drv-0 in /nix/store/zz1n4x7hlrxr059gif1q0y1ax85dmq67-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/6s3x2rngd7vnd4wzlw53za1syisin1ww-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
armv6l-unknown-linux-gnueabihf-strip is /nix/store/7az0hzy9vvnv4h0krlgckgpf9jrxyavc-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/6s3x2rngd7vnd4wzlw53za1syisin1ww-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc
checking for references to /tmp/nix-build-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf.drv-0 in /nix/store/6s3x2rngd7vnd4wzlw53za1syisin1ww-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/aajxm8w6ks62kw1lk202fvzn1nk601gx-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
gzipping man pages under /nix/store/aajxm8w6ks62kw1lk202fvzn1nk601gx-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man/share/man/
armv6l-unknown-linux-gnueabihf-strip is /nix/store/7az0hzy9vvnv4h0krlgckgpf9jrxyavc-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
patching script interpreter paths in /nix/store/aajxm8w6ks62kw1lk202fvzn1nk601gx-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man
checking for references to /tmp/nix-build-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf.drv-0 in /nix/store/aajxm8w6ks62kw1lk202fvzn1nk601gx-postgresql-9.6.9-armv6l-unknown-linux-gnueabihf-man...
```
