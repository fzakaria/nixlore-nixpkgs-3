From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmidiroute: 0.3.0 -> 0.4.0
Date: Wed, 28 Feb 2018 17:32:54 +0000
Message-ID: <35984.c369317578@nixpkgs.nixlore.dev>
In-Reply-To: <35984@nixpkgs.nixlore.dev>
References: <35984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35984#issuecomment-369317578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35984&attempt_id=2a379949-126e-41f9-bc80-aef030e79c34)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0
shrinking /nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0/bin/qmidiroute
gzipping man pages under /nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0/bin
patching script interpreter paths in /nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0
checking for references to /build in /nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0...
/nix/store/09jkcmjnszwx0i2gadfyzgnq3xsw5g2x-qmidiroute-0.4.0
```
