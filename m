From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Parity: ethereum client
Date: Thu, 01 Mar 2018 10:00:17 +0000
Message-ID: <35263.c369540566@nixpkgs.nixlore.dev>
In-Reply-To: <35263@nixpkgs.nixlore.dev>
References: <35263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35263#issuecomment-369540566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35263&attempt_id=29ac1362-9e17-4ac8-918c-e2ee3bae881d)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10
shrinking /nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10/bin/librlp_derive.so
shrinking /nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10/bin/parity
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10/bin
patching script interpreter paths in /nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10
checking for references to /build in /nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10...
/nix/store/0vp8p7xqfl3y21m5qqgxc3rm807mmky2-parity-1.8.10
/nix/store/dyh7gfimv3qr84j1sqy2650mla5q7l4j-parity-1.9.3
```
