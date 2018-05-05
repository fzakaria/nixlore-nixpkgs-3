From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger: enable python command
Date: Sat, 05 May 2018 21:16:28 +0000
Message-ID: <39919.c386835583@nixpkgs.nixlore.dev>
In-Reply-To: <39919@nixpkgs.nixlore.dev>
References: <39919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39919#issuecomment-386835583
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39919&attempt_id=4bef5937-8b70-4463-a51c-07f91b941c19)

Attempted: ledger

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1
shrinking /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1/bin/ledger
shrinking /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1/lib/python2.7/site-packages/ledger.so
shrinking /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1/lib/libledger.so.3
gzipping man pages under /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1/lib  /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1/bin
patching script interpreter paths in /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1
checking for references to /build in /nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1...
/nix/store/m32x7p59jqmjl1zpzzprfic2ycb7awj8-ledger-3.1.1
```
