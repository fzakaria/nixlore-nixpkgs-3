From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: 0.8.5 -> 0.9.0
Date: Thu, 28 Jun 2018 01:44:23 +0000
Message-ID: <42694.c400884226@nixpkgs.nixlore.dev>
In-Reply-To: <42694@nixpkgs.nixlore.dev>
References: <42694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42694#issuecomment-400884226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42694&attempt_id=f0cfba9c-786b-4b6b-9d76-481cc07cc703)

Attempted: nftables

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0
shrinking /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/sbin/nft
shrinking /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/lib/libnftables.so.0.0.0
gzipping man pages under /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/lib  /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/sbin
patching script interpreter paths in /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0
checking for references to /build in /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0...
moving /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/sbin/* to /nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0/bin
/nix/store/xpvl8c1gq5hhllnzq15m2bdhw26j4ras-nftables-0.9.0
```
