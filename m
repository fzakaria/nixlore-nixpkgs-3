From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.38.5 -> 0.38.6
Date: Tue, 16 Oct 2018 06:48:06 +0000
Message-ID: <48526.c430120733@nixpkgs.nixlore.dev>
In-Reply-To: <48526@nixpkgs.nixlore.dev>
References: <48526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48526#issuecomment-430120733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48526&attempt_id=5a9a7498-5a50-406d-8dad-36f92adde4dc)

Attempted: cherrytree

Partial log (click to expand)
```
Writing /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6/lib/python2.7/site-packages/CherryTree-0.38.6-py2.7.egg-info
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6
gzipping man pages under /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6/lib  /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6/bin
patching script interpreter paths in /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6
/nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6/share/cherrytree/glade/svg_to_png.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/s0c7hm8rnxaablbs5lmfm30qk32wnblx-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/bkyzyjdx5ipy01vly6bvfw6hjiplnm16-cherrytree-0.38.6...
```
