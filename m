From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.35 -> 6.36
Date: Wed, 14 Mar 2018 21:52:53 +0000
Message-ID: <37027.c373187315@nixpkgs.nixlore.dev>
In-Reply-To: <37027@nixpkgs.nixlore.dev>
References: <37027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37027#issuecomment-373187315
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37027&attempt_id=0019d2aa-2dd1-41c6-b0e0-d5946a5e1f51)

Attempted: ipset

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36
shrinking /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/sbin/ipset
shrinking /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/lib/libipset.so.11.0.0
gzipping man pages under /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/lib  /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/sbin
patching script interpreter paths in /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36
checking for references to /build in /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36...
moving /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/sbin/* to /nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36/bin
/nix/store/f3c2klw3zad6x8ilm8x40jbkrcm3j595-ipset-6.36
```
