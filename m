From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skrooge: 2.13.0 -> 2.16.2
Date: Sat, 17 Nov 2018 14:37:35 +0000
Message-ID: <50498.c439621817@nixpkgs.nixlore.dev>
In-Reply-To: <50498@nixpkgs.nixlore.dev>
References: <50498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50498#issuecomment-439621817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50498&attempt_id=c953aa2c-f892-4cd1-8a58-899a0988d8fe)

Attempted: skrooge

Partial log (click to expand)
```
shrinking /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2/lib/qt-5.11/plugins/skrooge_import_gnc.so
shrinking /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2/lib/qt-5.11/plugins/skrooge_operation.so
shrinking /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2/lib/libskgbankmodeler.so.2.16.2
shrinking /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2/lib/libskgbankgui.so.2.16.2
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2/lib  /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2/bin
patching script interpreter paths in /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2
checking for references to /build in /nix/store/ywj2hwyjv2kfpigfacvic74d1zqqx7rs-skrooge-2.16.2...
postPatchMkspecs
postPatchMkspecs
```
