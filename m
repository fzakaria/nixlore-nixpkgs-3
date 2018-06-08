From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nwipe: init at 0.24
Date: Fri, 08 Jun 2018 09:38:58 +0000
Message-ID: <41664.c395708273@nixpkgs.nixlore.dev>
In-Reply-To: <41664@nixpkgs.nixlore.dev>
References: <41664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41664#issuecomment-395708273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41664&attempt_id=8b69e959-37f9-437a-9d09-651fcfbb764e)

Attempted: nwipe

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24
shrinking /nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24/bin/nwipe
gzipping man pages under /nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24/bin
patching script interpreter paths in /nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24
checking for references to /build in /nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24...
/nix/store/jqlh3g2ppxfi8mm2js6ya0xwf96m378c-nwipe-0.24
```
