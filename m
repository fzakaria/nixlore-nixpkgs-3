From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.3.1 -> 2.3.2
Date: Wed, 09 May 2018 10:12:22 +0000
Message-ID: <40181.c387691594@nixpkgs.nixlore.dev>
In-Reply-To: <40181@nixpkgs.nixlore.dev>
References: <40181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40181#issuecomment-387691594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40181&attempt_id=caaafa69-df6d-4f7a-800d-68a44e87143d)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2/bin/keepassxc-cli
shrinking /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2/bin/keepassxc
shrinking /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2/lib  /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2/bin
patching script interpreter paths in /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2
checking for references to /build in /nix/store/yg8h1y11z4r8bmfncsrh3zgqyk0zq36l-keepassxc-2.3.2...
postPatchMkspecs
postPatchMkspecs
```
