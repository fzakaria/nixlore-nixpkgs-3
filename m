From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 22:51:46 +0000
Message-ID: <44037.c407577332@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-407577332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=26519fcb-f31f-49fe-91cf-cf065c113ce2)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/r3x4adgjmcqzd7nvkvmnsi2mng16i5hk-network-manager-applet-1.8.14-dev
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3x4adgjmcqzd7nvkvmnsi2mng16i5hk-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/r3x4adgjmcqzd7nvkvmnsi2mng16i5hk-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/r3x4adgjmcqzd7nvkvmnsi2mng16i5hk-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/lbz0pr60ny3ix0xd927mgwygclg232zp-network-manager-applet-1.8.14-devdoc
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lbz0pr60ny3ix0xd927mgwygclg232zp-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/lbz0pr60ny3ix0xd927mgwygclg232zp-network-manager-applet-1.8.14-devdoc...
/nix/store/jg9ln4yi37jfl8fpzp25s8y883dyc2py-network-manager-applet-1.8.14
```
