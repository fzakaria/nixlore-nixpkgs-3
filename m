From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloaty: 2018-05-22 -> 2018-06-15
Date: Sat, 14 Jul 2018 21:00:08 +0000
Message-ID: <43540.c405049518@nixpkgs.nixlore.dev>
In-Reply-To: <43540@nixpkgs.nixlore.dev>
References: <43540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43540#issuecomment-405049518
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43540&attempt_id=b1ad02e1-f052-468b-b779-097521ffad85)

Attempted: bloaty

Partial log (click to expand)
```
Total Test time (real) =   2.26 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15
shrinking /nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15/bin/bloaty
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15/lib  /nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15/bin
patching script interpreter paths in /nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15
checking for references to /build in /nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15...
/nix/store/cmbhrb5459qd94dv4im65az3znm5r2lw-bloaty-2018-06-15
```
