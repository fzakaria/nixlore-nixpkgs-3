From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libltc: 1.1.4 -> 1.3.0
Date: Tue, 27 Feb 2018 05:49:02 +0000
Message-ID: <35782.c368755372@nixpkgs.nixlore.dev>
In-Reply-To: <35782@nixpkgs.nixlore.dev>
References: <35782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35782#issuecomment-368755372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35782&attempt_id=566c8932-1024-4036-b4c2-08a6fa1ddaac)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libltc-1.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0
shrinking /nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0/lib/libltc.so.11.0.5
gzipping man pages under /nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0/lib
patching script interpreter paths in /nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0
checking for references to /build in /nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0...
/nix/store/h6b02293iipm7jkg8flrp2w134jhhrvg-libltc-1.3.0
```
