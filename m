From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gparted: 0.31.0 -> 0.32.0
Date: Fri, 24 Aug 2018 12:20:10 +0000
Message-ID: <45576.c415742497@nixpkgs.nixlore.dev>
In-Reply-To: <45576@nixpkgs.nixlore.dev>
References: <45576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45576#issuecomment-415742497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45576&attempt_id=e0bd708d-806a-4a18-bb9f-7724a5a7ad24)

Attempted: gparted

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0
shrinking /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/sbin/.gpartedbin-wrapped
gzipping man pages under /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/bin  /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/sbin
patching script interpreter paths in /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0
/nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/bin/.gparted-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0...
moving /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/sbin/* to /nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0/bin
/nix/store/14brfc2vi3z5wlb1yymn5b1drp7ciqa6-gparted-0.32.0
```
