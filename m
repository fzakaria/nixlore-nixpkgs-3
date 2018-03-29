From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wirelesstools: 30.pre2 -> 30
Date: Thu, 29 Mar 2018 14:39:23 +0000
Message-ID: <38042.c377256574@nixpkgs.nixlore.dev>
In-Reply-To: <38042@nixpkgs.nixlore.dev>
References: <38042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38042#issuecomment-377256574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38042&attempt_id=5a2803ba-2f3e-4e40-b7fc-8e081235b1b5)

Attempted: wirelesstools

Partial log (click to expand)
```
shrinking /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/sbin/iwpriv
shrinking /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/sbin/iwlist
shrinking /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/sbin/iwconfig
gzipping man pages under /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/lib  /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/sbin
patching script interpreter paths in /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30
checking for references to /build in /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30...
moving /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/sbin/* to /nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30/bin
/nix/store/1gb5sra9qhaswy0kwham86mpfpgg9rhb-wireless-tools-30
```
