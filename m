From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntl: darwin support
Date: Mon, 13 Aug 2018 22:00:14 +0000
Message-ID: <44995.c412679740@nixpkgs.nixlore.dev>
In-Reply-To: <44995@nixpkgs.nixlore.dev>
References: <44995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44995#issuecomment-412679740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44995&attempt_id=9d9908af-ed2c-4aa8-a5b1-cfd9bb7a9762)

Attempted: ntl

Partial log (click to expand)
```
libtool: install: (cd /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1/lib && { ln -s -f libntl.38.dylib libntl.dylib || { rm -f libntl.dylib && ln -s libntl.38.dylib libntl.dylib; }; })
libtool: install: cp -p .libs/libntl.lai /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1/lib/libntl.la
libtool: install: cp -p .libs/libntl.a /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1/lib/libntl.a
libtool: install: chmod 644 /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1/lib/libntl.a
libtool: install: ranlib /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1/lib/libntl.a
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1/lib
patching script interpreter paths in /nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1
/nix/store/9dzfq61jap3vfrx5hbvbby0n1wppxf2q-ntl-11.2.1
```
