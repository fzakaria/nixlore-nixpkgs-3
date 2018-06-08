From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndpi: 1.8 -> 2.2
Date: Fri, 08 Jun 2018 10:04:56 +0000
Message-ID: <41667.c395714884@nixpkgs.nixlore.dev>
In-Reply-To: <41667@nixpkgs.nixlore.dev>
References: <41667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41667#issuecomment-395714884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41667&attempt_id=01d8aec9-defe-4db7-8020-48aaa8269a75)

Attempted: ndpi

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2
shrinking /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2/bin/ndpiReader
shrinking /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2/lib/libndpi.so.1.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2/lib  /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2/bin
patching script interpreter paths in /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2
checking for references to /build in /nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2...
/nix/store/97sz54g70la3r2k9i96hyqp00n2bcip4-ndpi-2.2
```
