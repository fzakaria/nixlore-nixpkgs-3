From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: adapt postInstall hook to embedded-data-files build
Date: Wed, 28 Nov 2018 14:18:41 +0000
Message-ID: <51177.c442462247@nixpkgs.nixlore.dev>
In-Reply-To: <51177@nixpkgs.nixlore.dev>
References: <51177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51177#issuecomment-442462247
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51177&attempt_id=f6b35532-8b3e-47a6-bb73-fbe258ad51f3)

Attempted: pandoc

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hzz4wvcp2fid0y04g7fxnvqgv1fmiigm-pandoc-2.2.1/lib  /nix/store/hzz4wvcp2fid0y04g7fxnvqgv1fmiigm-pandoc-2.2.1/bin
patching script interpreter paths in /nix/store/hzz4wvcp2fid0y04g7fxnvqgv1fmiigm-pandoc-2.2.1
checking for references to /build in /nix/store/hzz4wvcp2fid0y04g7fxnvqgv1fmiigm-pandoc-2.2.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/04mb16787qrc42i8anx266a7si4wlk9m-pandoc-2.2.1-data
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/04mb16787qrc42i8anx266a7si4wlk9m-pandoc-2.2.1-data
checking for references to /build in /nix/store/04mb16787qrc42i8anx266a7si4wlk9m-pandoc-2.2.1-data...
/nix/store/hzz4wvcp2fid0y04g7fxnvqgv1fmiigm-pandoc-2.2.1
```
