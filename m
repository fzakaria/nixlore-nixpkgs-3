From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce hardware/bladeRF module
Date: Thu, 22 Nov 2018 11:35:24 +0000
Message-ID: <47297.c441002959@nixpkgs.nixlore.dev>
In-Reply-To: <47297@nixpkgs.nixlore.dev>
References: <47297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47297#issuecomment-441002959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47297&attempt_id=1a0a20fc-bc91-4832-9b7f-875f816c49da)

Attempted: libbladeRF

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2
shrinking /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2/bin/bladeRF-cli
shrinking /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2/bin/bladeRF-fsk
shrinking /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2/lib/libbladeRF.so.2
gzipping man pages under /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2/lib  /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2/bin
patching script interpreter paths in /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2
checking for references to /build in /nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2...
/nix/store/8czzkz8l6r5q01nifx63img8rc5i6h02-libbladeRF-2.0.2
```
