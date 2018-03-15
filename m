From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.11.0 -> 2.12.0
Date: Thu, 15 Mar 2018 15:48:30 +0000
Message-ID: <37116.c373424096@nixpkgs.nixlore.dev>
In-Reply-To: <37116@nixpkgs.nixlore.dev>
References: <37116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37116#issuecomment-373424096
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37116&attempt_id=fc5f1999-8d06-422a-829a-f3786670884c)

Attempted: skrooge

Partial log (click to expand)
```
shrinking /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0/lib/qt-5.10/plugins/skg_advice.so
shrinking /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0/lib/qt-5.10/plugins/designer/libskgbankgui.so.2.12.0
shrinking /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0/lib/qt-5.10/plugins/designer/libskgbasegui.so.2.12.0
shrinking /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0/lib/qt-5.10/plugins/sqldrivers/libskgsqlcipher.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0/lib  /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0/bin
patching script interpreter paths in /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0
checking for references to /build in /nix/store/r3dyap1543pq9jzb3l1zx06sr2xv92l9-skrooge-2.12.0...
postPatchMkspecs
postPatchMkspecs
```
