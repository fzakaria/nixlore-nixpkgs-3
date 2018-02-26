From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corosync: 2.4.2 -> 2.4.3
Date: Mon, 26 Feb 2018 02:11:27 +0000
Message-ID: <35599.c368370429@nixpkgs.nixlore.dev>
In-Reply-To: <35599@nixpkgs.nixlore.dev>
References: <35599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35599#issuecomment-368370429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35599&attempt_id=4e43aa4d-ed74-469c-bf47-67e095f8126e)

Partial log (click to expand)
```
shrinking /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/lib/libtotem_pg.so.5.0.0
shrinking /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/lib/libsam.so.4.4.0
gzipping man pages under /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/lib  /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/bin  /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/sbin 
patching script interpreter paths in /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3
/nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/bin/.corosync-blackbox-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-corosync-2.4.3.drv-0 in /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3...
moving /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/sbin/* to /nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3/bin
/nix/store/m08rvzr19g6c09xj6h6v073lxgyq0f53-corosync-2.4.3
```
