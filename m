From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzmf: 0.0.1 -> 0.0.2
Date: Tue, 27 Feb 2018 06:19:12 +0000
Message-ID: <35818.c368760161@nixpkgs.nixlore.dev>
In-Reply-To: <35818@nixpkgs.nixlore.dev>
References: <35818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35818#issuecomment-368760161
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35818&attempt_id=581ba2f2-35a3-495e-9b56-ec9ed51dd5d3)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libzmf-0.0.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2
shrinking /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2/bin/zmf2svg
shrinking /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2/bin/zmf2raw
shrinking /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2/lib/libzmf-0.0.so.0.0.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2/lib  /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2/bin
patching script interpreter paths in /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2
checking for references to /build in /nix/store/bgrc0pzlfp6nrwlixs5093ivz7xbh3fw-libzmf-0.0.2...
```
