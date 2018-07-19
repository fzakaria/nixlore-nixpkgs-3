From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpm: patch to fix w/musl, good for general use
Date: Thu, 19 Jul 2018 03:33:45 +0000
Message-ID: <43759.c406143927@nixpkgs.nixlore.dev>
In-Reply-To: <43759@nixpkgs.nixlore.dev>
References: <43759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43759#issuecomment-406143927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43759&attempt_id=f8d55fe6-5bc5-42e4-ae90-32062329cd0d)

Attempted: gpm

Partial log (click to expand)
```
shrinking /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/bin/hltest
shrinking /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/bin/mev
shrinking /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/lib/libgpm.so.2.1.0
gzipping man pages under /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/share/man/
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/lib  /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/bin  /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/sbin
patching script interpreter paths in /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7
checking for references to /build in /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7...
moving /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/sbin/* to /nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7/bin
/nix/store/4n692c26rlz1yf6bplxq2n2qwr4yskjg-gpm-1.20.7
```
