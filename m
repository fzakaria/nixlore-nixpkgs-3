From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matplotlib: 2.2.3 -> 3.0.0
Date: Sat, 03 Nov 2018 14:41:39 +0000
Message-ID: <49686.c435593042@nixpkgs.nixlore.dev>
In-Reply-To: <49686@nixpkgs.nixlore.dev>
References: <49686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49686#issuecomment-435593042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49686&attempt_id=44377743-f115-44ae-becb-7d3518a9c50d)

Attempted: python27Packages.matplotlib

Partial log (click to expand)
```
shrinking /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/_png.so
shrinking /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/_qhull.so
shrinking /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/_tri.so
shrinking /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/ft2font.so
shrinking /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/ttconv.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3/lib
patching script interpreter paths in /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3
checking for references to /build in /nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3...
/nix/store/0000ab329ryvc3gxycqa7wz5sd9zf57s-python2.7-matplotlib-2.2.3
```
