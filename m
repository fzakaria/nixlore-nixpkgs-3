From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbsd: 0.8.7 -> 0.9.1
Date: Wed, 23 May 2018 06:51:07 +0000
Message-ID: <40969.c391239670@nixpkgs.nixlore.dev>
In-Reply-To: <40969@nixpkgs.nixlore.dev>
References: <40969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40969#issuecomment-391239670
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40969&attempt_id=6f2839fe-3c7d-4b9d-8b33-60b62208f739)

Attempted: libbsd

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libbsd-0.9.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1
shrinking /nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1/lib/libbsd.so.0.9.1
gzipping man pages under /nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1/lib
patching script interpreter paths in /nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1
checking for references to /build in /nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1...
/nix/store/amj27qbpr0a9n36y9gyrx2dn8zy6rssx-libbsd-0.9.1
```
