From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneko: 1.2.5 -> 2.0b
Date: Fri, 09 Mar 2018 12:23:38 +0000
Message-ID: <36633.c371798649@nixpkgs.nixlore.dev>
In-Reply-To: <36633@nixpkgs.nixlore.dev>
References: <36633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36633#issuecomment-371798649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36633&attempt_id=fa3ff686-bef0-4dd5-a1e9-125ba838bfc4)

Partial log (click to expand)
```
install.man in . done
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b
shrinking /nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b/bin/oneko
gzipping man pages under /nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b/bin
patching script interpreter paths in /nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b
checking for references to /build in /nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b...
/nix/store/iv8gn1qb8fcxrsjqz2fivknn7cf1d22b-oneko-2.0b
```
