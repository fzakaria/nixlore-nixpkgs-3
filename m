From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgksu: fix build
Date: Tue, 13 Mar 2018 22:42:46 +0000
Message-ID: <36940.c372843754@nixpkgs.nixlore.dev>
In-Reply-To: <36940@nixpkgs.nixlore.dev>
References: <36940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36940#issuecomment-372843754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36940&attempt_id=898f9939-71d6-477f-b69f-f5a36a9dc0c5)

Attempted: libgksu

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12
shrinking /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12/bin/.gksu-properties-wrapped
shrinking /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12/lib/libgksu/gksu-run-helper
shrinking /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12/lib/libgksu2.so.0.0.2
gzipping man pages under /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12/lib  /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12/bin
patching script interpreter paths in /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12
checking for references to /build in /nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12...
/nix/store/20mzircgxm12582f8x4qkzi8r0gwvi6f-libgksu-2.0.12
```
