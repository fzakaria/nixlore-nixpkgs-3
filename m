From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lnav: 0.8.2 -> 0.8.3
Date: Tue, 27 Feb 2018 06:43:06 +0000
Message-ID: <35829.c368764299@nixpkgs.nixlore.dev>
In-Reply-To: <35829@nixpkgs.nixlore.dev>
References: <35829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35829#issuecomment-368764299
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35829&attempt_id=45aa4090-70e9-4e64-808f-9509891308f1)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/lnav-0.8.3'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3
shrinking /nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3/bin/lnav
gzipping man pages under /nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3/bin
patching script interpreter paths in /nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3
checking for references to /build in /nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3...
/nix/store/60jjacr99sx6bhxr450cg0inb6d41yhw-lnav-0.8.3
```
