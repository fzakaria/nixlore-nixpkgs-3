From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: 1.2 -> 1.3.3
Date: Sun, 23 Sep 2018 20:41:49 +0000
Message-ID: <46999.c423846354@nixpkgs.nixlore.dev>
In-Reply-To: <46999@nixpkgs.nixlore.dev>
References: <46999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46999#issuecomment-423846354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46999&attempt_id=99390234-938e-46e3-b962-32c787b5c114)

Attempted: tomboy

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9
shrinking /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9/lib/tomboy/libtomboy.so
gzipping man pages under /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9/lib  /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9/bin
patching script interpreter paths in /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9
checking for references to /build in /nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9...
/nix/store/fcd92ai74wkqfs6blp8isq22rj3qgf91-tomboy-1.15.9
```
