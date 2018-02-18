From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2: 2.2.0 -> 2.3.0
Date: Sun, 18 Feb 2018 21:28:10 +0000
Message-ID: <35146.c366549273@nixpkgs.nixlore.dev>
In-Reply-To: <35146@nixpkgs.nixlore.dev>
References: <35146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35146#issuecomment-366549273
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35146&attempt_id=b9853102-d18d-49e3-be1f-cffd0c9d1572)

Partial log (click to expand)
```
checking for libmagic ... no
Using PKGCONFIG: pkg-config
checking pkg-config flags for capstone... no
checking for libz ... yes
checking for libzip ... no
checking for libssl ... yes
checking pkg-config flags for openssl... yes
./configure: line 524: syntax error: support for $((arith)) is disabled
builder for '/nix/store/cwcbgagi9gs6k2idkh5mnzabib9gimla-radare2-2.3.0.drv' failed with exit code 2
error: build of '/nix/store/cwcbgagi9gs6k2idkh5mnzabib9gimla-radare2-2.3.0.drv' failed
```
