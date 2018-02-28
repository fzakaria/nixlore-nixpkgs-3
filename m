From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiggle: 1.0 -> 1.1
Date: Wed, 28 Feb 2018 05:11:44 +0000
Message-ID: <36090.c369123773@nixpkgs.nixlore.dev>
In-Reply-To: <36090@nixpkgs.nixlore.dev>
References: <36090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36090#issuecomment-369123773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36090&attempt_id=405b8919-fcb1-4c6f-8981-905e08cfd242)

Partial log (click to expand)
```
install flags: install SHELL=/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash CFLAGS=-I.\ -O3 STRIP=-s INSTALL=install BINDIR=/nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/bin MANDIR=/nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/share/man
install -d /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/bin /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/share/man/man1
install -s -m 755 wiggle /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/bin
install -m 644 wiggle.1 /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1/bin
patching script interpreter paths in /nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1
/nix/store/bxbymfq8nsxkvvxjd45h9cj5msidmgdb-wiggle-1.1
```
