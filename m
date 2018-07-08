From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.38.4 -> 0.38.5
Date: Sun, 08 Jul 2018 11:17:33 +0000
Message-ID: <43210.c403280496@nixpkgs.nixlore.dev>
In-Reply-To: <43210@nixpkgs.nixlore.dev>
References: <43210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43210#issuecomment-403280496
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43210&attempt_id=e8001b60-f984-4134-952a-4b620d2ab60a)

Attempted: cherrytree

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5
gzipping man pages under /nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5/lib  /nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5/bin
patching script interpreter paths in /nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5
/nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5/share/cherrytree/glade/svg_to_png.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5...
/nix/store/51w4b475n17x3cgczr06x5kczdz21aqw-cherrytree-0.38.5
```
