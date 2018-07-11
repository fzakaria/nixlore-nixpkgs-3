From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libndctl: 61.1 -> 61.2
Date: Wed, 11 Jul 2018 09:47:36 +0000
Message-ID: <43332.c404111006@nixpkgs.nixlore.dev>
In-Reply-To: <43332@nixpkgs.nixlore.dev>
References: <43332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43332#issuecomment-404111006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43332&attempt_id=d59eca4e-2f9b-4aff-9453-bb9f6d875d2c)

Attempted: libblockdev

The following builds were skipped because they don't evaluate on x86_64-linux: gfvs

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/c28vjwzs8rsk4dzyxwyjxfjfri374icg-libblockdev-2.18-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c28vjwzs8rsk4dzyxwyjxfjfri374icg-libblockdev-2.18-dev/lib
patching script interpreter paths in /nix/store/c28vjwzs8rsk4dzyxwyjxfjfri374icg-libblockdev-2.18-dev
checking for references to /build in /nix/store/c28vjwzs8rsk4dzyxwyjxfjfri374icg-libblockdev-2.18-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/jkyc81vhmc2nzhv29qrgf5jixwr98irs-libblockdev-2.18-devdoc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/jkyc81vhmc2nzhv29qrgf5jixwr98irs-libblockdev-2.18-devdoc
checking for references to /build in /nix/store/jkyc81vhmc2nzhv29qrgf5jixwr98irs-libblockdev-2.18-devdoc...
/nix/store/f0xvb7i2inx1h9k3vln1bqcis4yd3ich-libblockdev-2.18
```
