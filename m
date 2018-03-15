From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: 1.5.0 -> 1.6.0
Date: Thu, 15 Mar 2018 05:49:11 +0000
Message-ID: <37069.c373268181@nixpkgs.nixlore.dev>
In-Reply-To: <37069@nixpkgs.nixlore.dev>
References: <37069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37069#issuecomment-373268181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37069&attempt_id=f4439f34-f545-4c34-bb20-5d54f02b9e24)

Attempted: opendht

Partial log (click to expand)
```
shrinking /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/bin/dhtscanner
shrinking /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/bin/dhtchat
shrinking /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/bin/dhtnode
shrinking /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/lib/libopendht.so.0.0.0
gzipping man pages under /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/lib  /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0/bin
patching script interpreter paths in /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0
checking for references to /build in /nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0...
/nix/store/c50i6wc173szqav9k338hylkvn8vg42d-opendht-1.6.0
```
