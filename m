From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerofree: 1.1.0 -> 1.1.1
Date: Wed, 28 Feb 2018 18:20:11 +0000
Message-ID: <36104.c369333032@nixpkgs.nixlore.dev>
In-Reply-To: <36104@nixpkgs.nixlore.dev>
References: <36104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36104#issuecomment-369333032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36104&attempt_id=6d36f863-b7ea-4cc2-aa18-85755de0a8ea)

Partial log (click to expand)
```
gcc  -o zerofree zerofree.c -lext2fs
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g1mv9wq1naqivz53gpgc0q8xyd469sj2-zerofree-1.1.1
shrinking /nix/store/g1mv9wq1naqivz53gpgc0q8xyd469sj2-zerofree-1.1.1/bin/zerofree
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g1mv9wq1naqivz53gpgc0q8xyd469sj2-zerofree-1.1.1/bin
patching script interpreter paths in /nix/store/g1mv9wq1naqivz53gpgc0q8xyd469sj2-zerofree-1.1.1
checking for references to /build in /nix/store/g1mv9wq1naqivz53gpgc0q8xyd469sj2-zerofree-1.1.1...
/nix/store/g1mv9wq1naqivz53gpgc0q8xyd469sj2-zerofree-1.1.1
```
