From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfontsel: 1.0.5 -> 1.0.6
Date: Fri, 16 Mar 2018 03:37:19 +0000
Message-ID: <37145.c373593947@nixpkgs.nixlore.dev>
In-Reply-To: <37145@nixpkgs.nixlore.dev>
References: <37145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37145#issuecomment-373593947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37145&attempt_id=703c808e-1794-47b8-962c-a019932eedf3)

Attempted: xfontsel

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/h92vxr8ycnzwbcl6s1b8az5srw431d0d-xfontsel-1.0.6/share/X11/app-defaults'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 app-defaults/XFontSel '/nix/store/h92vxr8ycnzwbcl6s1b8az5srw431d0d-xfontsel-1.0.6/share/X11/app-defaults'
make[2]: Leaving directory '/private/tmp/nix-build-xfontsel-1.0.6.drv-0/xfontsel-1.0.6'
make[1]: Leaving directory '/private/tmp/nix-build-xfontsel-1.0.6.drv-0/xfontsel-1.0.6'
post-installation fixup
gzipping man pages under /nix/store/h92vxr8ycnzwbcl6s1b8az5srw431d0d-xfontsel-1.0.6/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/h92vxr8ycnzwbcl6s1b8az5srw431d0d-xfontsel-1.0.6/bin
patching script interpreter paths in /nix/store/h92vxr8ycnzwbcl6s1b8az5srw431d0d-xfontsel-1.0.6
/nix/store/h92vxr8ycnzwbcl6s1b8az5srw431d0d-xfontsel-1.0.6
```
