From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: 1.19 -> 1.20
Date: Tue, 27 Feb 2018 17:56:16 +0000
Message-ID: <35879.c368967893@nixpkgs.nixlore.dev>
In-Reply-To: <35879@nixpkgs.nixlore.dev>
References: <35879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35879#issuecomment-368967893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35879&attempt_id=75fe513d-b0c4-4236-8eba-73284314828c)

Partial log (click to expand)
```
install -m 644 ./doc/lzip.1 "/nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20/share/man/man1/lzip.1"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20
shrinking /nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20/bin/lzip
gzipping man pages under /nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20/bin
patching script interpreter paths in /nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20
checking for references to /build in /nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20...
/nix/store/gp0w2ra26vmdfv91ffydg0p6vdp2dn0c-lzip-1.20
```
