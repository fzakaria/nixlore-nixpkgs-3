From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uget: 2.2.0 -> 2.2.1
Date: Thu, 15 Mar 2018 18:32:37 +0000
Message-ID: <37134.c373479264@nixpkgs.nixlore.dev>
In-Reply-To: <37134@nixpkgs.nixlore.dev>
References: <37134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37134#issuecomment-373479264
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37134&attempt_id=92164a98-4f90-47f1-946d-948d29c8d239)

Attempted: uget

Partial log (click to expand)
```
post-installation fixup
Wrapping program /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1/bin/uget-gtk-1to2
Wrapping program /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1/bin/uget-gtk
shrinking RPATHs of ELF executables and libraries in /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1
shrinking /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1/bin/.uget-gtk-wrapped
shrinking /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1/bin/.uget-gtk-1to2-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1/bin
patching script interpreter paths in /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1
checking for references to /build in /nix/store/2si0rmqs5dlwp918g1yzrdc2vynrjlw0-uget-2.2.1...
```
