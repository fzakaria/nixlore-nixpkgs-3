From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update jupyter packages to python 3 only packages with 27 support
Date: Sun, 04 Nov 2018 02:47:47 +0000
Message-ID: <49721.c435637535@nixpkgs.nixlore.dev>
In-Reply-To: <49721@nixpkgs.nixlore.dev>
References: <49721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49721#issuecomment-435637535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49721&attempt_id=ea68b598-7168-4240-9e90-37184b0515e1)

Attempted: python27Packages.ipython, python36Packages.jupyter_console

Partial log (click to expand)
```
/build/jupyter_console-6.0.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0/lib  /nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0/bin
patching script interpreter paths in /nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0
checking for references to /build in /nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0...
wrapping `/nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0/bin/jupyter-console'...
/nix/store/l085qn94y2q27j47cyjk3rcfr3lsibh1-python2.7-ipython-5.8.0
/nix/store/hrkn6dxvvnbibmrrvw006zihfmsqvdvy-python3.6-jupyter_console-6.0.0
```
