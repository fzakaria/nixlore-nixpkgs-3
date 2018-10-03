From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmesode: 0.9.1 -> 0.9.2
Date: Wed, 03 Oct 2018 15:16:15 +0000
Message-ID: <47767.c426675839@nixpkgs.nixlore.dev>
In-Reply-To: <47767@nixpkgs.nixlore.dev>
References: <47767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47767#issuecomment-426675839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47767&attempt_id=ec9fc9ce-b88e-4973-bc72-823221c790eb)

Attempted: libmesode

Partial log (click to expand)
```
 /nix/store/hr4y6cdbg56hc8b6vjdim5p7247gkk8z-coreutils-8.30/bin/install -c -m 644 libmesode.pc '/nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2
shrinking /nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2/lib/libmesode.so.0.0.0
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2/lib
patching script interpreter paths in /nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2
checking for references to /build in /nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2...
/nix/store/3c0cy8h5v7zzs219324cf8xr83jb5cv2-libmesode-0.9.2
```
