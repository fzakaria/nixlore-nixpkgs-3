From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurialFull: 4.7.2 -> 4.8
Date: Fri, 09 Nov 2018 17:16:48 +0000
Message-ID: <50037.c437429840@nixpkgs.nixlore.dev>
In-Reply-To: <50037@nixpkgs.nixlore.dev>
References: <50037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50037#issuecomment-437429840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50037&attempt_id=62315531-7993-49cc-9166-3bf5e883ce7c)

Attempted: mercurialFull

Partial log (click to expand)
```
shrinking /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/lib/python2.7/site-packages/mercurial/zstd.so
shrinking /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/lib/python2.7/site-packages/hgext/fsmonitor/pywatchman/bser.so
gzipping man pages under /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/lib  /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/bin
patching script interpreter paths in /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8
/nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/share/cgi-bin/hgweb.cgi: interpreter directive changed from "/usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
checking for references to /build in /nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8...
wrapping `/nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8/bin/.hg-wrapped'...
/nix/store/ypkbr22i0b2pwzb8dyvlgky7hd6pa9pp-mercurial-4.8
```
