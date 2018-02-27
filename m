From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinfinity: 0.6.5 -> 0.7.1
Date: Tue, 27 Feb 2018 05:43:57 +0000
Message-ID: <35776.c368754592@nixpkgs.nixlore.dev>
In-Reply-To: <35776@nixpkgs.nixlore.dev>
References: <35776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35776#issuecomment-368754592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35776&attempt_id=e0345283-8dcf-4df6-8201-f86577c0dd52)

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1/share/gtk-doc
rmdir: failed to remove '/nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1
shrinking /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1/lib/libinftext-0.7.so.0.0.0
shrinking /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1/lib/libinfinity-0.7.so.0.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1/lib
patching script interpreter paths in /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1
checking for references to /build in /nix/store/gd5dafhb6fna8ssl09miv292w8cba6jz-libinfinity-0.7.1...
```
