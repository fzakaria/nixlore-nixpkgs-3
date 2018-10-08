From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: 1.38.4 -> 1.38.6
Date: Mon, 08 Oct 2018 18:15:18 +0000
Message-ID: <47779.c427930726@nixpkgs.nixlore.dev>
In-Reply-To: <47779@nixpkgs.nixlore.dev>
References: <47779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47779#issuecomment-427930726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47779&attempt_id=87ff1f92-fbe7-4b35-81b8-7875a0ba4401)

Attempted: libguestfs

Partial log (click to expand)
```
shrinking /nix/store/si5fsg9ix2g9912yx36ag7v3jvda5xmg-libguestfs-1.38.6/lib/perl5/site_perl/5.28.0/x86_64-linux-thread-multi/auto/Sys/Guestfs/Guestfs.so
gzipping man pages under /nix/store/si5fsg9ix2g9912yx36ag7v3jvda5xmg-libguestfs-1.38.6/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/si5fsg9ix2g9912yx36ag7v3jvda5xmg-libguestfs-1.38.6/lib  /nix/store/si5fsg9ix2g9912yx36ag7v3jvda5xmg-libguestfs-1.38.6/bin
patching script interpreter paths in /nix/store/si5fsg9ix2g9912yx36ag7v3jvda5xmg-libguestfs-1.38.6
checking for references to /build in /nix/store/si5fsg9ix2g9912yx36ag7v3jvda5xmg-libguestfs-1.38.6...
running install tests
Formatting 'disk1.img', fmt=qcow2 size=10737418240 cluster_size=65536 lazy_refcounts=off refcount_bits=16
/dev/sda: unknown
/dev/sda1: ext2
```
