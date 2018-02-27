From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmng: 2.0.2 -> 2.0.3
Date: Tue, 27 Feb 2018 05:49:12 +0000
Message-ID: <35788.c368755395@nixpkgs.nixlore.dev>
In-Reply-To: <35788@nixpkgs.nixlore.dev>
References: <35788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35788#issuecomment-368755395
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35788&attempt_id=354af99e-dc0f-4904-bcbe-02954e2303f6)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/01bdkimj3km44cxd0qk0c7m7127n6w1z-libmng-2.0.3-dev/lib
patching script interpreter paths in /nix/store/01bdkimj3km44cxd0qk0c7m7127n6w1z-libmng-2.0.3-dev
checking for references to /build in /nix/store/01bdkimj3km44cxd0qk0c7m7127n6w1z-libmng-2.0.3-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/am91wsxc1dk17yy01fjlfaj95w4fvlvi-libmng-2.0.3-devdoc
gzipping man pages under /nix/store/am91wsxc1dk17yy01fjlfaj95w4fvlvi-libmng-2.0.3-devdoc/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/am91wsxc1dk17yy01fjlfaj95w4fvlvi-libmng-2.0.3-devdoc
checking for references to /build in /nix/store/am91wsxc1dk17yy01fjlfaj95w4fvlvi-libmng-2.0.3-devdoc...
/nix/store/kf1ysa0sx4sj0ba1ny0a82fa22m9v47h-libmng-2.0.3
```
