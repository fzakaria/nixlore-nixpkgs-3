From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifdnfc: init at 2016-03-01
Date: Mon, 01 Oct 2018 22:39:15 +0000
Message-ID: <47625.c426087709@nixpkgs.nixlore.dev>
In-Reply-To: <47625@nixpkgs.nixlore.dev>
References: <47625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47625#issuecomment-426087709
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47625&attempt_id=8af1fe1d-fb35-4d3f-abb5-491feed2a92c)

Attempted: ifdnfc

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01
shrinking /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01/pcsc/drivers/ifdnfc.bundle/Contents/Linux/libifdnfc.so.0.1.4
shrinking /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01/bin/ifdnfc-activate
shrinking /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01/lib/libifdnfc.so.0.0.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01/lib  /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01/bin
patching script interpreter paths in /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01
checking for references to /build in /nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01...
/nix/store/ndxpyqcppamzh716g52gm11ia73fiiv3-ifdnfc-2016-03-01
```
