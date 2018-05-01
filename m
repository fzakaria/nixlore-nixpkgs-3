From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luafilesystem: 1.6.3 -> 1.7.0
Date: Tue, 01 May 2018 20:12:04 +0000
Message-ID: <39711.c385775917@nixpkgs.nixlore.dev>
In-Reply-To: <39711@nixpkgs.nixlore.dev>
References: <39711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39711#issuecomment-385775917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39711&attempt_id=6a8fed18-8279-454a-9a97-aebbdb01ccf0)

Attempted: luaPackages.luafilesystem

Partial log (click to expand)
```
mkdir -p /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0/lib/lua/5.2
cp src/lfs.so /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0/lib/lua/5.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0
shrinking /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0/lib/lua/5.2/lfs.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0/lib
patching script interpreter paths in /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0
checking for references to /build in /nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0...
/nix/store/fwwx9mpjnvs7vr92sdak3kqkvqmy4rsn-lua5.2-filesystem-1.7.0
```
