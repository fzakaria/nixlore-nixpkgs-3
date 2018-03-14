From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.03.10 -> 2018.03.14
Date: Wed, 14 Mar 2018 22:12:27 +0000
Message-ID: <37003.c373192417@nixpkgs.nixlore.dev>
In-Reply-To: <37003@nixpkgs.nixlore.dev>
References: <37003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37003#issuecomment-373192417
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37003&attempt_id=ebd82142-52e8-4c87-93dc-ecb030a61154)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.3.14
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14
gzipping man pages under /nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14/lib  /nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14/bin
patching script interpreter paths in /nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14
checking for references to /build in /nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14...
wrapping `/nix/store/zwsg64cs0mcaam4vgpxjnll1c243539q-youtube-dl-2018.03.14/bin/youtube-dl'...
```
