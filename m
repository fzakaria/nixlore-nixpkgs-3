From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libminc: 2017-09-14 -> 2018-01-17
Date: Wed, 09 May 2018 23:41:12 +0000
Message-ID: <40244.c387907136@nixpkgs.nixlore.dev>
In-Reply-To: <40244@nixpkgs.nixlore.dev>
References: <40244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40244#issuecomment-387907136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40244&attempt_id=9ecee751-9d4e-4153-aa03-4a2b45c4a8c8)

Attempted: libminc

Partial log (click to expand)
```
-- Installing: /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17/include/minc_io_4d_volume.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17
shrinking /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17/lib/libminc2.so.5.2.0
shrinking /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17/lib/libminc_io.so.5.2.0
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17/lib
patching script interpreter paths in /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17
checking for references to /build in /nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17...
/nix/store/dy6j5zshnmfvkcdd69kma4mkw3qisfri-libminc-2018-01-17
```
