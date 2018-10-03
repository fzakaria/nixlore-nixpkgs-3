From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.19 -> 2.20
Date: Wed, 03 Oct 2018 15:32:25 +0000
Message-ID: <47770.c426682058@nixpkgs.nixlore.dev>
In-Reply-To: <47770@nixpkgs.nixlore.dev>
References: <47770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47770#issuecomment-426682058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47770&attempt_id=ee2f7f5f-50ce-4ab9-b224-fe90d5a62fc7)

Attempted: libblockdev

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/xp9ii2qhqk4v9rb468dx7qmbh7lr4w6d-libblockdev-2.20-dev
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xp9ii2qhqk4v9rb468dx7qmbh7lr4w6d-libblockdev-2.20-dev/lib
patching script interpreter paths in /nix/store/xp9ii2qhqk4v9rb468dx7qmbh7lr4w6d-libblockdev-2.20-dev
checking for references to /build in /nix/store/xp9ii2qhqk4v9rb468dx7qmbh7lr4w6d-libblockdev-2.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7yymv7s2mfca8x5y87ibqcgkk9wbpwhl-libblockdev-2.20-devdoc
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7yymv7s2mfca8x5y87ibqcgkk9wbpwhl-libblockdev-2.20-devdoc
checking for references to /build in /nix/store/7yymv7s2mfca8x5y87ibqcgkk9wbpwhl-libblockdev-2.20-devdoc...
/nix/store/33j18l0xmz2vm48fhb8q1qkxcr964qm3-libblockdev-2.20
```
