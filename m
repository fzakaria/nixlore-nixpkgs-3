From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: use qt5.9 instead of latest qt5
Date: Sun, 24 Jun 2018 18:51:18 +0000
Message-ID: <42533.c399778624@nixpkgs.nixlore.dev>
In-Reply-To: <42533@nixpkgs.nixlore.dev>
References: <42533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42533#issuecomment-399778624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42533&attempt_id=7e698c87-e193-4c0b-8c49-c9e43efa0953)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3/bin/keepassxc-proxy
shrinking /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3/bin/keepassxc-cli
shrinking /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3/share/man/
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3/lib  /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3/bin
patching script interpreter paths in /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3
checking for references to /build in /nix/store/pzsr27chaax440i0dscg7rsaaygc1dlp-keepassxc-2.3.3...
postPatchMkspecs
postPatchMkspecs
```
