From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkdatabox: 0.9.2.0 -> 0.9.3.0
Date: Fri, 09 Mar 2018 01:18:13 +0000
Message-ID: <36589.c371680986@nixpkgs.nixlore.dev>
In-Reply-To: <36589@nixpkgs.nixlore.dev>
References: <36589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36589#issuecomment-371680986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36589&attempt_id=632ec46a-46ab-47bb-9167-8047929b6684)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gtkdatabox-0.9.3.0'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pvlrb88vcsfvyag2c9rrwn6q72nmhk8r-gtkdatabox-0.9.3.0
shrinking /nix/store/pvlrb88vcsfvyag2c9rrwn6q72nmhk8r-gtkdatabox-0.9.3.0/lib/libgtkdatabox-0.9.3.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvlrb88vcsfvyag2c9rrwn6q72nmhk8r-gtkdatabox-0.9.3.0/lib
patching script interpreter paths in /nix/store/pvlrb88vcsfvyag2c9rrwn6q72nmhk8r-gtkdatabox-0.9.3.0
checking for references to /build in /nix/store/pvlrb88vcsfvyag2c9rrwn6q72nmhk8r-gtkdatabox-0.9.3.0...
/nix/store/pvlrb88vcsfvyag2c9rrwn6q72nmhk8r-gtkdatabox-0.9.3.0
```
