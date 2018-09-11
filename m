From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Tue, 11 Sep 2018 13:06:11 +0000
Message-ID: <46463.c420267415@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-420267415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46463&attempt_id=0b202a07-7f51-4165-9a12-323ef3e34fa7)

Attempted: freeimage

Partial log (click to expand)
```
ln -sf libfreeimageplus.so.3 //nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0/lib/libfreeimageplus.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0
shrinking /nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0/lib/libfreeimage-3.18.0.so
shrinking /nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0/lib/libfreeimageplus-3.18.0.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0/lib
patching script interpreter paths in /nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0
checking for references to /build in /nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0...
/nix/store/6wvsb849882kdrz8126kir6g2lp46nb1-freeimage-3.18.0
```
