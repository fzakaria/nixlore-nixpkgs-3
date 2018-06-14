From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.2 -> 1.20.3
Date: Thu, 14 Jun 2018 11:44:56 +0000
Message-ID: <41999.c397265912@nixpkgs.nixlore.dev>
In-Reply-To: <41999@nixpkgs.nixlore.dev>
References: <41999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41999#issuecomment-397265912
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41999&attempt_id=37e63556-2eb4-4db3-95fa-605ff49833df)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/s8g53fd943rsrnpih79akszwfb2n0r5s-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3
shrinking /nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3/lib/libuv.so.1.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3/lib
patching script interpreter paths in /nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3
checking for references to /build in /nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3...
/nix/store/dl3ypy2iji6j3j08v040shx2fnf1pykc-libuv-1.20.3
```
