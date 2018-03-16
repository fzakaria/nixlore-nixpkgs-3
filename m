From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: 6.11.5 -> 7.0.1
Date: Fri, 16 Mar 2018 13:56:09 +0000
Message-ID: <37173.c373720475@nixpkgs.nixlore.dev>
In-Reply-To: <37173@nixpkgs.nixlore.dev>
References: <37173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37173#issuecomment-373720475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37173&attempt_id=8ec89bb0-fa3c-40e1-a939-f4c367a77698)

Attempted: dhcpcd

Partial log (click to expand)
```
shrinking /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/lib/dhcpcd/dev/udev.so
shrinking /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/sbin/dhcpcd
gzipping man pages under /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/lib  /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/libexec  /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/sbin
patching script interpreter paths in /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1
/nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/libexec/dhcpcd-run-hooks: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1...
moving /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/sbin/* to /nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1/bin
/nix/store/lr2qvh6skfjps959kk2zrwghqmhy3w5z-dhcpcd-7.0.1
```
