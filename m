From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: 1.38.2 -> 1.38.3
Date: Sat, 21 Jul 2018 09:36:08 +0000
Message-ID: <43752.c406783949@nixpkgs.nixlore.dev>
In-Reply-To: <43752@nixpkgs.nixlore.dev>
References: <43752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43752#issuecomment-406783949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43752&attempt_id=b9669f9f-5791-4e61-aac8-5adf69c21503)

Attempted: libguestfs

Partial log (click to expand)
```
gzipping man pages under /nix/store/1szvwnk9ibgjfa72vz9hnr5mxmg2a63s-libguestfs-1.38.3/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1szvwnk9ibgjfa72vz9hnr5mxmg2a63s-libguestfs-1.38.3/lib  /nix/store/1szvwnk9ibgjfa72vz9hnr5mxmg2a63s-libguestfs-1.38.3/bin
patching script interpreter paths in /nix/store/1szvwnk9ibgjfa72vz9hnr5mxmg2a63s-libguestfs-1.38.3
checking for references to /build in /nix/store/1szvwnk9ibgjfa72vz9hnr5mxmg2a63s-libguestfs-1.38.3...
running install tests
Formatting 'disk1.img', fmt=qcow2 size=10737418240 cluster_size=65536 lazy_refcounts=off refcount_bits=16
/dev/sda: unknown
/dev/sda1: ext2
/nix/store/1szvwnk9ibgjfa72vz9hnr5mxmg2a63s-libguestfs-1.38.3
```
