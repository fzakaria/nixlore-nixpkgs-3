From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.2 -> 2.3.3
Date: Wed, 09 May 2018 18:58:49 +0000
Message-ID: <40238.c387841364@nixpkgs.nixlore.dev>
In-Reply-To: <40238@nixpkgs.nixlore.dev>
References: <40238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40238#issuecomment-387841364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40238&attempt_id=f949be2d-0a3e-4e7a-b4d5-95315024d4de)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/bin/keepassxc
shrinking /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/lib  /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3
checking for references to /build in /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```
