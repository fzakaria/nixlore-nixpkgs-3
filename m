From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBC: 2.3.4 -> 2.3.5
Date: Wed, 28 Feb 2018 18:36:08 +0000
Message-ID: <36078.c369337913@nixpkgs.nixlore.dev>
In-Reply-To: <36078@nixpkgs.nixlore.dev>
References: <36078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36078#issuecomment-369337913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36078&attempt_id=6926594e-6123-404c-9d20-67e0f20c06c7)

Partial log (click to expand)
```
shrinking /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/bin/isql
shrinking /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/lib/libodbccr.so.2.0.0
shrinking /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/lib/libodbc.so.2.0.0
shrinking /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/lib/libodbcinst.so.2.0.0
gzipping man pages under /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/lib  /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5/bin
patching script interpreter paths in /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5
checking for references to /build in /nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5...
/nix/store/vrdn3abwiv016pgjx95x5fs3scvwgc9n-unixODBC-2.3.5
```
