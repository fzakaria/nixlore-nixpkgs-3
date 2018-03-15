From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: move to DRVs over PPDs
Date: Thu, 15 Mar 2018 01:30:59 +0000
Message-ID: <37048.c373230278@nixpkgs.nixlore.dev>
In-Reply-To: <37048@nixpkgs.nixlore.dev>
References: <37048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37048#issuecomment-373230278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37048&attempt_id=b090aa26-0efd-40f4-a525-21ac958b51a7)

Attempted: splix

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315
shrinking /nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315/lib/cups/filter/pstoqpdl
shrinking /nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315/lib/cups/filter/rastertoqpdl
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315/lib
patching script interpreter paths in /nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315
checking for references to /build in /nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315...
/nix/store/dw63h0fgcn6x7zc9x3fmz9d7aag3ay5v-splix-svn-315
```
