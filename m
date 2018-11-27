From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfsutils: fix cross compilation
Date: Tue, 27 Nov 2018 21:25:48 +0000
Message-ID: <51145.c442222945@nixpkgs.nixlore.dev>
In-Reply-To: <51145@nixpkgs.nixlore.dev>
References: <51145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51145#issuecomment-442222945
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51145&attempt_id=4bca585e-c9d5-4a7a-bf09-59b8e737fc13)

Attempted: jfsutils

Partial log (click to expand)
```
shrinking /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/sbin/jfs_fscklog
shrinking /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/sbin/fsck.jfs
shrinking /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/sbin/jfs_fsck
gzipping man pages under /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/share/man/
strip is /nix/store/8ka8xfsc330vavalzkpsl2war3hfavb4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/sbin
patching script interpreter paths in /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15
checking for references to /build/ in /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15...
moving /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/sbin/* to /nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15/bin
/nix/store/yr10xbcq4cvwvskd2dlnr384792jqbaw-jfsutils-1.1.15
```
