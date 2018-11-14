From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroquery: init at 0.3.8
Date: Wed, 14 Nov 2018 18:47:32 +0000
Message-ID: <50360.c438774130@nixpkgs.nixlore.dev>
In-Reply-To: <50360@nixpkgs.nixlore.dev>
References: <50360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50360#issuecomment-438774130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50360&attempt_id=b35c2ce7-99f2-46e7-88bb-6b2ef071446f)

Attempted: python36Packages.matplotlib

Partial log (click to expand)
```
shrinking /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2/lib/python3.6/site-packages/matplotlib/_png.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2/lib/python3.6/site-packages/matplotlib/_qhull.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2/lib/python3.6/site-packages/matplotlib/_tri.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2/lib/python3.6/site-packages/matplotlib/ft2font.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2/lib/python3.6/site-packages/matplotlib/ttconv.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2/lib
patching script interpreter paths in /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2
checking for references to /build in /nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2...
/nix/store/7mpxk499bwivs1b2yqnlwf85166fqz7y-python3.6-matplotlib-3.0.2
```
