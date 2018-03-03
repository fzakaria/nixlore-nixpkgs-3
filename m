From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt-pepper: 0.5.0 -> 0.5.5
Date: Sat, 03 Mar 2018 16:39:33 +0000
Message-ID: <36256.c370161310@nixpkgs.nixlore.dev>
In-Reply-To: <36256@nixpkgs.nixlore.dev>
References: <36256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36256#issuecomment-370161310
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36256&attempt_id=bf8f8a1d-1c9e-48fc-97c7-73ec46051ef7)

Partial log (click to expand)
```
Successfully installed salt-pepper-0.5.5
/build/salt-pepper-0.5.5
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5/lib  /nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5/bin
patching script interpreter paths in /nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5
checking for references to /build in /nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5...
wrapping `/nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5/bin/pepper'...
/nix/store/z4ipm0wx0hmimdhkblnj866w78wnrqxg-salt-pepper-0.5.5
```
