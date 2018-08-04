From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: build and install macOS App Bundle
Date: Sat, 04 Aug 2018 03:43:44 +0000
Message-ID: <43612.c410420566@nixpkgs.nixlore.dev>
In-Reply-To: <43612@nixpkgs.nixlore.dev>
References: <43612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43612#issuecomment-410420566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43612&attempt_id=a44b5ea4-a901-4884-83f7-7ebafb9c75a2)

Attempted: mpv

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0
shrinking /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0/lib/libmpv.so.1.101.0
shrinking /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0/bin/.mpv-wrapped
gzipping man pages under /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0/lib  /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0/bin
patching script interpreter paths in /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0
checking for references to /build in /nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0...
/nix/store/zr3blyxf1wi5whyxjwdjd6ag4asd0kgk-mpv-0.29.0
```
