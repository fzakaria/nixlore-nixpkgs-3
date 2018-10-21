From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: update RDMA support to rdma-core
Date: Sun, 21 Oct 2018 21:29:42 +0000
Message-ID: <48797.c431705692@nixpkgs.nixlore.dev>
In-Reply-To: <48797@nixpkgs.nixlore.dev>
References: <48797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48797#issuecomment-431705692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48797&attempt_id=7fbc580b-4e66-4091-962b-ecb0745380e6)

Attempted: corosync

Partial log (click to expand)
```
shrinking /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/sbin/corosync-cpgtool
shrinking /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/sbin/corosync-keygen
gzipping man pages under /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/lib  /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/bin  /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/sbin
patching script interpreter paths in /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3
/nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/bin/.corosync-blackbox-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3...
moving /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/sbin/* to /nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3/bin
/nix/store/rk423x4c2bl6qa76s7qwwnq6i14b082j-corosync-2.4.3
```
