From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxcfs: 3.0.0 -> 3.0.1
Date: Wed, 06 Jun 2018 07:52:31 +0000
Message-ID: <41543.c394975788@nixpkgs.nixlore.dev>
In-Reply-To: <41543@nixpkgs.nixlore.dev>
References: <41543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41543#issuecomment-394975788
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41543&attempt_id=6419f8cb-f161-49a2-a4a5-7dc9f44871e1)

Attempted: lxcfs

Partial log (click to expand)
```
shrinking /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/bin/lxcfs
shrinking /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/lib/lxcfs/liblxcfs.so
gzipping man pages under /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/lib  /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/bin
patching script interpreter paths in /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1
/nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/share/lxcfs/lxc.reboot.hook: interpreter directive changed from "/bin/sh -eu" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh -eu"
/nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1/share/lxcfs/lxc.mount.hook: interpreter directive changed from "/bin/sh -e" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh -e"
checking for references to /build in /nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1...
/nix/store/zzhalwf3nrzy9l61cq2akrvrbks3rp08-lxcfs-3.0.1
```
