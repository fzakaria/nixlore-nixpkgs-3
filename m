From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlib: 19.8 -> 19.9
Date: Mon, 26 Feb 2018 05:29:28 +0000
Message-ID: <35617.c368394212@nixpkgs.nixlore.dev>
In-Reply-To: <35617@nixpkgs.nixlore.dev>
References: <35617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35617#issuecomment-368394212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35617&attempt_id=24fdbd9e-fcca-4f86-8a25-90d06de3550d)

Partial log (click to expand)
```
-- Installing: /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9/lib/cmake/dlib/dlibConfig.cmake
-- Installing: /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9/lib/cmake/dlib/dlibConfigVersion.cmake
-- Installing: /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9/lib/pkgconfig/dlib-1.pc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9
shrinking /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9/lib/libdlib.so.19.9.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9/lib
patching script interpreter paths in /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9
checking for references to /build in /nix/store/xdr9dbwj9lq3mzrnah1bwrbz3ps2vv84-dlib-19.9...
```
