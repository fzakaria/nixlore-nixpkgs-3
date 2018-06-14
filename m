From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnftnl: 1.1.0 -> 1.1.1
Date: Thu, 14 Jun 2018 11:18:23 +0000
Message-ID: <41995.c397259920@nixpkgs.nixlore.dev>
In-Reply-To: <41995@nixpkgs.nixlore.dev>
References: <41995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41995#issuecomment-397259920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41995&attempt_id=5072dd33-c2c7-4de1-b226-35c110988c98)

Attempted: libnftnl

Partial log (click to expand)
```
make[2]: Leaving directory '/build/libnftnl-1.1.1'
make[1]: Leaving directory '/build/libnftnl-1.1.1'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/64jakzndddx2swi0a3li3ywl98riim01-libnftnl-1.1.1
shrinking /nix/store/64jakzndddx2swi0a3li3ywl98riim01-libnftnl-1.1.1/lib/libnftnl.so.7.3.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/64jakzndddx2swi0a3li3ywl98riim01-libnftnl-1.1.1/lib
patching script interpreter paths in /nix/store/64jakzndddx2swi0a3li3ywl98riim01-libnftnl-1.1.1
checking for references to /build in /nix/store/64jakzndddx2swi0a3li3ywl98riim01-libnftnl-1.1.1...
/nix/store/64jakzndddx2swi0a3li3ywl98riim01-libnftnl-1.1.1
```
