From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxcfs: 3.0.1 -> 3.0.2
Date: Fri, 24 Aug 2018 09:19:40 +0000
Message-ID: <45561.c415703533@nixpkgs.nixlore.dev>
In-Reply-To: <45561@nixpkgs.nixlore.dev>
References: <45561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45561#issuecomment-415703533
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45561&attempt_id=f1b87551-2c27-49de-93ea-e3b68ead036c)

Attempted: lxcfs

Partial log (click to expand)
```
shrinking /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/bin/lxcfs
shrinking /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/lib/lxcfs/liblxcfs.so
gzipping man pages under /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/lib  /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/bin
patching script interpreter paths in /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2
/nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/share/lxcfs/lxc.reboot.hook: interpreter directive changed from "/bin/sh -eu" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -eu"
/nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2/share/lxcfs/lxc.mount.hook: interpreter directive changed from "/bin/sh -e" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh -e"
checking for references to /build in /nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2...
/nix/store/srk4qz2319cskz2n1drp5d1n1mnswzln-lxcfs-3.0.2
```
