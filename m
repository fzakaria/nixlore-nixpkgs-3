From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt.obconf-qt: 0.12.0 -> 0.13.0
Date: Sun, 24 Jun 2018 02:57:56 +0000
Message-ID: <42475.c399725006@nixpkgs.nixlore.dev>
In-Reply-To: <42475@nixpkgs.nixlore.dev>
References: <42475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42475#issuecomment-399725006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42475&attempt_id=68bd1521-cdc2-4f07-a9c2-7500c05eb197)

Attempted: lxqt.obconf-qt

Partial log (click to expand)
```
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xxb340s8kyzqpc8pyc17pz0ccbm214vj-obconf-qt-0.13.0
shrinking /nix/store/xxb340s8kyzqpc8pyc17pz0ccbm214vj-obconf-qt-0.13.0/bin/obconf-qt
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xxb340s8kyzqpc8pyc17pz0ccbm214vj-obconf-qt-0.13.0/bin
patching script interpreter paths in /nix/store/xxb340s8kyzqpc8pyc17pz0ccbm214vj-obconf-qt-0.13.0
checking for references to /build in /nix/store/xxb340s8kyzqpc8pyc17pz0ccbm214vj-obconf-qt-0.13.0...
postPatchMkspecs
/nix/store/xxb340s8kyzqpc8pyc17pz0ccbm214vj-obconf-qt-0.13.0
```
