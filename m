From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpm: patch to fix w/musl, good for general use
Date: Wed, 18 Jul 2018 19:44:36 +0000
Message-ID: <43759.c406051252@nixpkgs.nixlore.dev>
In-Reply-To: <43759@nixpkgs.nixlore.dev>
References: <43759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43759#issuecomment-406051252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43759&attempt_id=fdab9c3e-49e0-4887-8b73-0015d61f6e7c)

Attempted: gpm

Partial log (click to expand)
```
shrinking /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/bin/display-buttons
shrinking /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/lib/libgpm.so.2.1.0
shrinking /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/sbin/gpm
gzipping man pages under /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/lib  /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/bin  /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/sbin
patching script interpreter paths in /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7
checking for references to /build in /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7...
moving /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/sbin/* to /nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7/bin
/nix/store/kvx6yia7i7jz8cf8v7ls5g2pcazqyiwr-gpm-1.20.7
```
