From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.38.4 -> 0.38.5
Date: Sun, 08 Jul 2018 10:33:29 +0000
Message-ID: <43210.c403278274@nixpkgs.nixlore.dev>
In-Reply-To: <43210@nixpkgs.nixlore.dev>
References: <43210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43210#issuecomment-403278274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43210&attempt_id=ff518e5a-d469-42bc-8f43-099eb457392b)

Attempted: cherrytree

Partial log (click to expand)
```
Writing /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5/lib/python2.7/site-packages/CherryTree-0.38.5-py2.7.egg-info
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5
gzipping man pages under /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5/lib  /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5/bin
patching script interpreter paths in /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5
/nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5/share/cherrytree/glade/svg_to_png.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/7yzhj0nalknbsal136nvcb7czcaqnhz4-cherrytree-0.38.5...
```
