From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwinfo: 21.57 -> 21.58
Date: Sun, 14 Oct 2018 15:20:00 +0000
Message-ID: <48416.c429634970@nixpkgs.nixlore.dev>
In-Reply-To: <48416@nixpkgs.nixlore.dev>
References: <48416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48416#issuecomment-429634970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48416&attempt_id=0da14625-4549-4e96-8615-b993a5589580)

Attempted: hwinfo

Partial log (click to expand)
```
shrinking /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/bin/check_hd
shrinking /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/bin/mk_isdnhwdb
shrinking /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/lib/libhd.so.21.58
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/lib  /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/bin
patching script interpreter paths in /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58
/nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/bin/getsysinfo: interpreter directive changed from " /bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58/bin/convert_hd: interpreter directive changed from " /usr/bin/perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58...
/nix/store/6pkhwj3m31b07w1qxdd5ngxppp0zhlj0-hwinfo-21.58
```
