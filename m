From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RPostgres: fix configure paths and includes
Date: Mon, 10 Sep 2018 03:16:48 +0000
Message-ID: <46445.c419775867@nixpkgs.nixlore.dev>
In-Reply-To: <46445@nixpkgs.nixlore.dev>
References: <46445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46445#issuecomment-419775867
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46445&attempt_id=eda7f4d1-fc48-46c0-aa4c-e2fc8850f227)

Attempted: rPackages.RPostgres

Partial log (click to expand)
```
** building package indices
** testing if installed package can be loaded
* DONE (RPostgres)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i2xyd70mlpnz0zz872nrig944wncw69p-r-RPostgres-1.1.1
shrinking /nix/store/i2xyd70mlpnz0zz872nrig944wncw69p-r-RPostgres-1.1.1/library/RPostgres/libs/RPostgres.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/i2xyd70mlpnz0zz872nrig944wncw69p-r-RPostgres-1.1.1
checking for references to /build in /nix/store/i2xyd70mlpnz0zz872nrig944wncw69p-r-RPostgres-1.1.1...
/nix/store/i2xyd70mlpnz0zz872nrig944wncw69p-r-RPostgres-1.1.1
```
