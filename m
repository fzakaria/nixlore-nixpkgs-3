From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: 2.2.4 -> 2.3.0
Date: Wed, 28 Feb 2018 20:30:44 +0000
Message-ID: <36133.c369372580@nixpkgs.nixlore.dev>
In-Reply-To: <36133@nixpkgs.nixlore.dev>
References: <36133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36133#issuecomment-369372580
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36133&attempt_id=c7d2f54e-f313-411a-b934-57d9469b3d6c)

Partial log (click to expand)
```
shrinking /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0/bin/keepassxc-cli
shrinking /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0/bin/keepassxc
gzipping man pages under /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0/lib  /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0/bin
patching script interpreter paths in /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0
checking for references to /build in /nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/dmz3w56np3bxnq6im850rvxlf5z88qzg-keepassxc-2.3.0
```
