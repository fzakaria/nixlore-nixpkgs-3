From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.3.1 -> 2.3.2
Date: Sun, 30 Sep 2018 20:48:05 +0000
Message-ID: <47565.c425750834@nixpkgs.nixlore.dev>
In-Reply-To: <47565@nixpkgs.nixlore.dev>
References: <47565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47565#issuecomment-425750834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47565&attempt_id=e20fc746-1869-4270-8b69-293b744ae1f4)

Attempted: gdal

Partial log (click to expand)
```
wrapping `/nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/bin/mkgraticule.py'...
wrapping `/nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/bin/ogrmerge.py'...
wrapping `/nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/bin/pct2rgb.py'...
wrapping `/nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/bin/rgb2pct.py'...
glibPreFixupPhase
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/lib  /nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/bin
patching script interpreter paths in /nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2
/nix/store/scqyhn12k2rcz8lakb7sy1ypiypca6zi-gdal-2.3.2/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
```
