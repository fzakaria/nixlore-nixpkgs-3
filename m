From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.0.1 -> 12.1.1
Date: Tue, 23 Oct 2018 15:07:03 +0000
Message-ID: <48886.c432286307@nixpkgs.nixlore.dev>
In-Reply-To: <48886@nixpkgs.nixlore.dev>
References: <48886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48886#issuecomment-432286307
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48886&attempt_id=7a86ebcb-45fc-434e-9c7f-19b3eeca7de0)

Attempted: sysstat

Partial log (click to expand)
```
shrinking /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/bin/sar
shrinking /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/lib/sa/sadc
gzipping man pages under /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/lib  /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/bin
patching script interpreter paths in /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1
/nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/lib/sa/sa2: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1/lib/sa/sa1: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1...
/nix/store/xn0mdbvm0cb4y6z01z3jx1f5a51payap-sysstat-12.1.1
```
