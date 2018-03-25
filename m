From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv_gtk: 2.5.10 -> 2.5.11
Date: Sun, 25 Mar 2018 20:58:12 +0000
Message-ID: <37794.c376002869@nixpkgs.nixlore.dev>
In-Reply-To: <37794@nixpkgs.nixlore.dev>
References: <37794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37794#issuecomment-376002869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37794&attempt_id=ce007f9d-0a9a-4004-ab10-98ab0a1ce675)

Attempted: freeciv_gtk

Partial log (click to expand)
```
shrinking /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/bin/freeciv-gtk2
shrinking /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/bin/freeciv-server
shrinking /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/lib/libfreeciv-srv.so.0.0.0
shrinking /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/lib/libfreeciv.so.0.0.0
gzipping man pages under /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/lib  /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11/bin
patching script interpreter paths in /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11
checking for references to /build in /nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11...
/nix/store/dx1mcdwcxik25krf8p1bh1201wjzlr81-freeciv-gtk-2.5.11
```
