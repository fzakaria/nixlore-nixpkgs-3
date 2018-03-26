From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: disable backtrace, fix build w/musl
Date: Mon, 26 Mar 2018 00:17:21 +0000
Message-ID: <37818.c376015655@nixpkgs.nixlore.dev>
In-Reply-To: <37818@nixpkgs.nixlore.dev>
References: <37818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37818#issuecomment-376015655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37818&attempt_id=1d696f8f-d112-430c-b12e-c27ca7ab9faa)

Attempted: btrfs-progs

Partial log (click to expand)
```
shrinking /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/bin/btrfs-debug-tree
shrinking /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/bin/mkfs.btrfs
shrinking /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/bin/btrfs
gzipping man pages under /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/lib  /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/bin
patching script interpreter paths in /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1
/nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1/bin/fsck.btrfs: interpreter directive changed from "/bin/sh -f" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh -f"
checking for references to /build in /nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1...
/nix/store/232lqzbda9phyvwg935v82lnk6iwgj81-btrfs-progs-4.15.1
```
