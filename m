From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.09.07 -> 2018.10.24
Date: Fri, 26 Oct 2018 05:39:24 +0000
Message-ID: <49131.c433292427@nixpkgs.nixlore.dev>
In-Reply-To: <49131@nixpkgs.nixlore.dev>
References: <49131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49131#issuecomment-433292427
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49131&attempt_id=e77d250f-d102-4e54-91bb-3db5f6e7dbe8)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 755 -d /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24//share/man//man5/
install -m 644 -t /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24
gzipping man pages under /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24/lib
patching script interpreter paths in /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24
checking for references to /build in /nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24...
/nix/store/v62isakjkd2cmsdhql5m4fz1yk1qxyf1-wireless-regdb-2018.10.24
```
