From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-mutter: 3.20.34 -> 3.20.35
Date: Sat, 10 Nov 2018 07:11:53 +0000
Message-ID: <50135.c437564167@nixpkgs.nixlore.dev>
In-Reply-To: <50135@nixpkgs.nixlore.dev>
References: <50135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50135#issuecomment-437564167
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50135&attempt_id=2eeb0b83-5136-4539-a138-83c89245852d)

Attempted: deepin.deepin-mutter

Partial log (click to expand)
```
shrinking /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/libexec/mutter-restart-helper
shrinking /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/bin/deepin-mutter
shrinking /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/lib/libdeepin-mutter.so.0.0.0
shrinking /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/lib/deepin-mutter/plugins/default.so
gzipping man pages under /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/lib  /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/libexec  /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35/bin
patching script interpreter paths in /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35
checking for references to /build in /nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35...
/nix/store/z204jv11dn87618r047vxa20qcj7dyqq-deepin-mutter-3.20.35
```
