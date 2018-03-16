From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znc: 1.6.5 -> 1.6.6
Date: Fri, 16 Mar 2018 04:00:15 +0000
Message-ID: <37146.c373596803@nixpkgs.nixlore.dev>
In-Reply-To: <37146@nixpkgs.nixlore.dev>
References: <37146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37146#issuecomment-373596803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37146&attempt_id=204e5f72-cca2-4ac8-9643-0bde056f9e79)

Attempted: znc

Partial log (click to expand)
```
shrinking /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/lib/znc/webadmin.so
shrinking /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/lib/znc/autocycle.so
shrinking /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/bin/znc
gzipping man pages under /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/lib  /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/bin
patching script interpreter paths in /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6
/nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6/bin/znc-buildmod: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6...
/nix/store/d2gbhfb4qpcgjh0b3kb3r5jm66mja4ln-znc-1.6.6
```
