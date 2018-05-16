From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-ipython: 5.6.0 -> 5.7.0
Date: Wed, 16 May 2018 06:54:50 +0000
Message-ID: <40576.c389414514@nixpkgs.nixlore.dev>
In-Reply-To: <40576@nixpkgs.nixlore.dev>
References: <40576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40576#issuecomment-389414514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40576&attempt_id=586e58d0-8cd8-4098-9cd7-4d0cf84842c8)

Attempted: python2.pkgs.ipython_5

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0
gzipping man pages under /nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/lib  /nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/bin
patching script interpreter paths in /nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0
checking for references to /build in /nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0...
wrapping `/nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/bin/ipython'...
wrapping `/nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/bin/iptest2'...
wrapping `/nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/bin/ipython2'...
wrapping `/nix/store/w3b9cs99vypjhq94nlwciy5l7ylg96qg-python2.7-ipython-5.7.0/bin/iptest'...
```
