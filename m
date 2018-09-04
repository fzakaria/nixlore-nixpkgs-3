From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.11.3 -> 0.12.0
Date: Tue, 04 Sep 2018 21:41:01 +0000
Message-ID: <46067.c418527344@nixpkgs.nixlore.dev>
In-Reply-To: <46067@nixpkgs.nixlore.dev>
References: <46067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46067#issuecomment-418527344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46067&attempt_id=1180aa29-86e0-4699-a62c-013ece212678)

Attempted: kitty

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fmsh7048dx2g4r545lwadjq28wkh818v-kitty-0.12.0/lib  /nix/store/fmsh7048dx2g4r545lwadjq28wkh818v-kitty-0.12.0/bin
patching script interpreter paths in /nix/store/fmsh7048dx2g4r545lwadjq28wkh818v-kitty-0.12.0
/nix/store/fmsh7048dx2g4r545lwadjq28wkh818v-kitty-0.12.0/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/fmsh7048dx2g4r545lwadjq28wkh818v-kitty-0.12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/874xh4svba6wp7bwiiw32cixkh3g4n3a-kitty-0.12.0-terminfo
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/874xh4svba6wp7bwiiw32cixkh3g4n3a-kitty-0.12.0-terminfo
checking for references to /build in /nix/store/874xh4svba6wp7bwiiw32cixkh3g4n3a-kitty-0.12.0-terminfo...
/nix/store/fmsh7048dx2g4r545lwadjq28wkh818v-kitty-0.12.0
```
