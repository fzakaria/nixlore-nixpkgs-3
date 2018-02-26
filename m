From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphoto2: 2.5.11 -> 2.5.15
Date: Mon, 26 Feb 2018 11:05:45 +0000
Message-ID: <35663.c368465760@nixpkgs.nixlore.dev>
In-Reply-To: <35663@nixpkgs.nixlore.dev>
References: <35663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35663#issuecomment-368465760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35663&attempt_id=0f7ffdb8-33ee-4ffa-a7ac-9e60c9fe9207)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15
shrinking /nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15/bin/gphoto2
gzipping man pages under /nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15/bin
patching script interpreter paths in /nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15
checking for references to /build in /nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15...
/nix/store/p0y65kh0qj5sh4pdr5c5hg36zx4m65yv-gphoto2-2.5.15
/nix/store/gql1lgxz0p39dxcz11vbz2wrqp2f0ihy-libgphoto2-2.5.16
```
