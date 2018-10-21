From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: update RDMA support to rdma-core
Date: Sun, 21 Oct 2018 21:31:43 +0000
Message-ID: <48797.c431705829@nixpkgs.nixlore.dev>
In-Reply-To: <48797@nixpkgs.nixlore.dev>
References: <48797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48797#issuecomment-431705829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48797&attempt_id=66f527a3-9035-43a4-8782-89dde00174ae)

Attempted: corosync

Partial log (click to expand)
```
shrinking /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/lib/libcpg.so.4.1.0
shrinking /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/lib/libcorosync_common.so.4.0.0
gzipping man pages under /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/lib  /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/bin  /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/sbin
patching script interpreter paths in /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3
/nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/bin/.corosync-blackbox-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3...
moving /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/sbin/* to /nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3/bin
/nix/store/5jvl9pzabw131kzzq0k7bq6jls6wj5c6-corosync-2.4.3
```
