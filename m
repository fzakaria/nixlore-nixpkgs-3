From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: 2.2.4 -> 2.3.0
Date: Mon, 14 May 2018 11:31:15 +0000
Message-ID: <40493.c388785494@nixpkgs.nixlore.dev>
In-Reply-To: <40493@nixpkgs.nixlore.dev>
References: <40493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40493#issuecomment-388785494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40493&attempt_id=439ff66b-2a99-4274-8586-2dc8025f72fc)

Attempted: gdal

Partial log (click to expand)
```
wrapping `/nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/bin/mkgraticule.py'...
wrapping `/nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/bin/ogrmerge.py'...
wrapping `/nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/bin/pct2rgb.py'...
wrapping `/nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/bin/rgb2pct.py'...
glibPreFixupPhase
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/lib  /nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/bin
patching script interpreter paths in /nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0
/nix/store/6ak0h00s8zb0k8hk95pshz21ab6mn0qz-gdal-2.3.0/bin/gdal-config: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```
