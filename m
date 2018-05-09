From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.2 -> 2.3.3
Date: Wed, 09 May 2018 19:05:29 +0000
Message-ID: <40238.c387843222@nixpkgs.nixlore.dev>
In-Reply-To: <40238@nixpkgs.nixlore.dev>
References: <40238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40238#issuecomment-387843222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40238&attempt_id=237c8e3c-a845-49f4-9ffd-7cd421ca5a03)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/bin/keepassxc-proxy
shrinking /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/lib  /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3
checking for references to /build in /nix/store/zigsv7pk57azhdxwygnb1qj7pf7119p4-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```
