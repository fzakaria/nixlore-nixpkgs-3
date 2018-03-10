From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darling-dmg: fix build with gcc7
Date: Sat, 10 Mar 2018 18:52:47 +0000
Message-ID: <36686.c372055097@nixpkgs.nixlore.dev>
In-Reply-To: <36686@nixpkgs.nixlore.dev>
References: <36686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36686#issuecomment-372055097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36686&attempt_id=fb153f81-c77d-4e2c-a1a4-ec46485c01e3)

Partial log (click to expand)
```
-- Installing: /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4/bin/darling-dmg
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4
shrinking /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4/bin/darling-dmg
shrinking /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4/lib/libdmg.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4/lib  /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4/bin
patching script interpreter paths in /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4
checking for references to /build in /nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4...
/nix/store/9l1bhnmxpdi7mil3w810q9i3v7gc9ayf-darling-dmg-1.0.4
```
