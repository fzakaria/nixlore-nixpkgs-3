From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-image-viewer: init at 1.2.23
Date: Tue, 11 Sep 2018 13:04:57 +0000
Message-ID: <46463.c420267037@nixpkgs.nixlore.dev>
In-Reply-To: <46463@nixpkgs.nixlore.dev>
References: <46463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46463#issuecomment-420267037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46463&attempt_id=a6eea9e3-068c-4d95-84f3-0ebc075a2a1c)

Attempted: freeimage

Partial log (click to expand)
```
ln -sf libfreeimageplus.so.3 //nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0/lib/libfreeimageplus.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0
shrinking /nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0/lib/libfreeimageplus-3.18.0.so
shrinking /nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0/lib/libfreeimage-3.18.0.so
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0/lib
patching script interpreter paths in /nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0
checking for references to /build in /nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0...
/nix/store/8pr84c6dgljrjafzw3bqqc1246avy52f-freeimage-3.18.0
```
