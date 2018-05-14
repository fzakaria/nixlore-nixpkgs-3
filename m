From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libite: 2.0.1 -> 2.0.2
Date: Mon, 14 May 2018 09:17:05 +0000
Message-ID: <40484.c388751242@nixpkgs.nixlore.dev>
In-Reply-To: <40484@nixpkgs.nixlore.dev>
References: <40484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40484#issuecomment-388751242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40484&attempt_id=a23c7e80-d5f5-41c6-9ec6-bd8cd93c01e0)

Attempted: libite

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/naarzbhrc25il5apxf2s1d6npnv5bdwj-libite-2.0.2
shrinking /nix/store/naarzbhrc25il5apxf2s1d6npnv5bdwj-libite-2.0.2/lib/libite.so.5.0.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/naarzbhrc25il5apxf2s1d6npnv5bdwj-libite-2.0.2/lib
patching script interpreter paths in /nix/store/naarzbhrc25il5apxf2s1d6npnv5bdwj-libite-2.0.2
checking for references to /build in /nix/store/naarzbhrc25il5apxf2s1d6npnv5bdwj-libite-2.0.2...
/nix/store/naarzbhrc25il5apxf2s1d6npnv5bdwj-libite-2.0.2
```
