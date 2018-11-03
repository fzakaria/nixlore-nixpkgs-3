From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matplotlib: 2.2.3 -> 3.0.0
Date: Sat, 03 Nov 2018 14:38:25 +0000
Message-ID: <49686.c435592815@nixpkgs.nixlore.dev>
In-Reply-To: <49686@nixpkgs.nixlore.dev>
References: <49686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49686#issuecomment-435592815
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49686&attempt_id=07b2c23f-e0fd-49b5-9d0a-086a5dcd89f8)

Attempted: python36Packages.matplotlib

Partial log (click to expand)
```
shrinking /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/_png.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/_qhull.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/_tri.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/ft2font.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0/lib/python3.6/site-packages/matplotlib/ttconv.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0/lib
patching script interpreter paths in /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0
checking for references to /build in /nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0...
/nix/store/sw0iclsv73jb7jqgjczymj8c8am988y0-python3.6-matplotlib-3.0.0
```
