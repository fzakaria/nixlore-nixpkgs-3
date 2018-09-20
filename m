From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireless-regdb: 2018.05.31 -> 2018.09.07
Date: Thu, 20 Sep 2018 08:53:09 +0000
Message-ID: <46942.c423099574@nixpkgs.nixlore.dev>
In-Reply-To: <46942@nixpkgs.nixlore.dev>
References: <46942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46942#issuecomment-423099574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46942&attempt_id=4cc7de49-c855-4fbb-91de-e616aa845c00)

Attempted: wireless-regdb

Partial log (click to expand)
```
install -m 755 -d /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07//share/man//man5/
install -m 644 -t /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07//share/man//man5/ regulatory.bin.5.gz regulatory.db.5.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07
gzipping man pages under /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07/lib
patching script interpreter paths in /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07
checking for references to /build in /nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07...
/nix/store/172bkwp5d32qh0bvfsj2zdqyvzr73cc1-wireless-regdb-2018.09.07
```
