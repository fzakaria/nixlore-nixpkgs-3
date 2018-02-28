From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimg: 2.7 -> 2.7.4
Date: Wed, 28 Feb 2018 18:34:21 +0000
Message-ID: <36105.c369337385@nixpkgs.nixlore.dev>
In-Reply-To: <36105@nixpkgs.nixlore.dev>
References: <36105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36105#issuecomment-369337385
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36105&attempt_id=1bea98be-4d0a-4e4c-aaba-e362a1b4ba16)

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/27cbvvmjyk7qjx5j28s39xjam5vw9mzk-zimg-2.7.4
shrinking /nix/store/27cbvvmjyk7qjx5j28s39xjam5vw9mzk-zimg-2.7.4/lib/libzimg.so.2.0.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/27cbvvmjyk7qjx5j28s39xjam5vw9mzk-zimg-2.7.4/lib
patching script interpreter paths in /nix/store/27cbvvmjyk7qjx5j28s39xjam5vw9mzk-zimg-2.7.4
checking for references to /build in /nix/store/27cbvvmjyk7qjx5j28s39xjam5vw9mzk-zimg-2.7.4...
/nix/store/27cbvvmjyk7qjx5j28s39xjam5vw9mzk-zimg-2.7.4
```
