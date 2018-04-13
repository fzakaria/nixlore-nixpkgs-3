From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenprint: 5.2.13 -> 5.2.14
Date: Fri, 13 Apr 2018 12:13:54 +0000
Message-ID: <38898.c381116682@nixpkgs.nixlore.dev>
In-Reply-To: <38898@nixpkgs.nixlore.dev>
References: <38898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38898#issuecomment-381116682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38898&attempt_id=7fe4ef09-bbcc-4515-97db-6d9b99785f24)

Attempted: gutenprint

Partial log (click to expand)
```
shrinking /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/lib/gutenprint/5.2/modules/print-canon.so
shrinking /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/lib/gutenprint/5.2/modules/color-traditional.so
shrinking /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/lib/libgutenprint.so.2.7.0
gzipping man pages under /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/lib  /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/bin  /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/sbin
patching script interpreter paths in /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14
checking for references to /build in /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14...
moving /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/sbin/* to /nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14/bin
/nix/store/kgcqxh0kdd9gbl4rn8f5lbsqb57hj7sg-gutenprint-5.2.14
```
