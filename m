From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: 0.7.19 -> 0.7.21
Date: Fri, 08 Jun 2018 08:37:49 +0000
Message-ID: <41662.c395691609@nixpkgs.nixlore.dev>
In-Reply-To: <41662@nixpkgs.nixlore.dev>
References: <41662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41662#issuecomment-395691609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41662&attempt_id=d74b62ad-740b-4fac-82ab-5a91ca658ea7)

Attempted: pynac

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jp6i44grb5q4y0xza2vgpb20zwkgabcw-pynac-0.7.21
shrinking /nix/store/jp6i44grb5q4y0xza2vgpb20zwkgabcw-pynac-0.7.21/lib/libpynac.so.18.2.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jp6i44grb5q4y0xza2vgpb20zwkgabcw-pynac-0.7.21/lib
patching script interpreter paths in /nix/store/jp6i44grb5q4y0xza2vgpb20zwkgabcw-pynac-0.7.21
checking for references to /build in /nix/store/jp6i44grb5q4y0xza2vgpb20zwkgabcw-pynac-0.7.21...
/nix/store/jp6i44grb5q4y0xza2vgpb20zwkgabcw-pynac-0.7.21
```
