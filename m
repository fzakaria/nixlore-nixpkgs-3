From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.11 -> 0.9.13
Date: Thu, 14 Jun 2018 03:56:38 +0000
Message-ID: <41956.c397162943@nixpkgs.nixlore.dev>
In-Reply-To: <41956@nixpkgs.nixlore.dev>
References: <41956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41956#issuecomment-397162943
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41956&attempt_id=e8b3ad3d-5009-4056-989c-db393eba8c3c)

Attempted: smenu

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13
shrinking /nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13/bin/smenu
gzipping man pages under /nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13/bin
patching script interpreter paths in /nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13
checking for references to /build in /nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13...
/nix/store/90dnvl41i2hziz7hi3syi3sgl41avkna-smenu-0.9.13
```
