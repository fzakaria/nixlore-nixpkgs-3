From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-ltc: 3.0.5.1 -> 3.0.6.2
Date: Wed, 14 Mar 2018 19:27:09 +0000
Message-ID: <35628.c373145921@nixpkgs.nixlore.dev>
In-Reply-To: <35628@nixpkgs.nixlore.dev>
References: <35628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35628#issuecomment-373145921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35628&attempt_id=00f463ca-0028-4bea-a3d5-933b7b8fef55)

Attempted: electrum-ltc

Partial log (click to expand)
```
/build/Electrum-LTC-3.0.6.2
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2/lib  /nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2/bin
patching script interpreter paths in /nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2
checking for references to /build in /nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2...
wrapping `/nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2/bin/electrum-ltc'...
running install tests
/nix/store/1rr2frhfvcqqjq3ji6jp5vc1jkdr29gd-electrum-ltc-3.0.6.2
```
