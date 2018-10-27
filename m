From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdadm: use shared system-sendmail
Date: Sat, 27 Oct 2018 10:27:41 +0000
Message-ID: <49229.c433609090@nixpkgs.nixlore.dev>
In-Reply-To: <49229@nixpkgs.nixlore.dev>
References: <49229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49229#issuecomment-433609090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49229&attempt_id=715f09d3-1721-4f1d-9064-909c03ac0c83)

Attempted: mdadm, opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/sbin/mdmon
shrinking /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/sbin/mdadm
gzipping man pages under /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/lib  /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/sbin
patching script interpreter paths in /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0
checking for references to /build in /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0...
moving /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/sbin/* to /nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0/bin
/nix/store/0hdyyqclpm1lr922klq2m7szxs8pg8m8-mdadm-4.0
/nix/store/ihdq6cklcsdnkac9x6ly2y5r8bir707a-opensmtpd-6.4.0p1
```
