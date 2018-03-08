From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.37.6 -> 0.38.4
Date: Thu, 08 Mar 2018 15:30:52 +0000
Message-ID: <36496.c371522172@nixpkgs.nixlore.dev>
In-Reply-To: <36496@nixpkgs.nixlore.dev>
References: <36496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36496#issuecomment-371522172
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36496&attempt_id=4ece1360-f341-4903-b758-c5afd8391977)

Partial log (click to expand)
```
Writing /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4/lib/python2.7/site-packages/CherryTree-0.38.4-py2.7.egg-info
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4
gzipping man pages under /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4/lib  /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4/bin
patching script interpreter paths in /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4
/nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4/share/cherrytree/glade/svg_to_png.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/5crgsfgy8n7v50hrihx4mhxdqa01nrmw-python-2.7.14/bin/python2"
checking for references to /build in /nix/store/4if589ss01fpixx6svgh1f7p8njy2vq4-cherrytree-0.38.4...
```
