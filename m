From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:16:48 +0000
Message-ID: <35581.c371785429@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371785429
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=5f07ebfa-97aa-402b-b66c-8bf3e596e17f)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/54n0a2r28q17j9qbybs6bllg6la04jhf-lua5.1-posix-34.0.4/lib
patching script interpreter paths in /nix/store/54n0a2r28q17j9qbybs6bllg6la04jhf-lua5.1-posix-34.0.4
checking for references to /build in /nix/store/54n0a2r28q17j9qbybs6bllg6la04jhf-lua5.1-posix-34.0.4...
/nix/store/vgkbahamvp5a8sgk47adck2qglm4m7ry-lua5.1-bit32-5.3.0
/nix/store/sbllmd75j6m6f5b102rgkvbqrclnz002-lua5.2-bit32-5.3.0
/nix/store/n9bsrlwxxqb288mhv81jffqa2vz2kd5v-lua5.1-bit32-5.3.0
/nix/store/54n0a2r28q17j9qbybs6bllg6la04jhf-lua5.1-posix-34.0.4
/nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4
/nix/store/ijg0bsmwlvflar34fphk7mpy9x8l72dw-lua5.1-posix-34.0.4
```
