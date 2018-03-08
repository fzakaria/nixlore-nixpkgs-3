From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifsicle: 1.90 -> 1.91
Date: Thu, 08 Mar 2018 16:31:52 +0000
Message-ID: <36536.c371542004@nixpkgs.nixlore.dev>
In-Reply-To: <36536@nixpkgs.nixlore.dev>
References: <36536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36536#issuecomment-371542004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36536&attempt_id=22e84cee-5e68-479c-aa57-c6818f9991a2)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91
shrinking /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91/bin/gifdiff
shrinking /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91/bin/gifsicle
gzipping man pages under /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91/bin
patching script interpreter paths in /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91
checking for references to /build in /nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91...
/nix/store/85qpbgz39736v28qlza9fl4fqh8wc8lz-gifsicle-1.91
```
