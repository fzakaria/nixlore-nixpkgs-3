From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdrm: 2.4.94 -> 2.4.96
Date: Sat, 27 Oct 2018 17:38:14 +0000
Message-ID: <49292.c433640426@nixpkgs.nixlore.dev>
In-Reply-To: <49292@nixpkgs.nixlore.dev>
References: <49292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49292#issuecomment-433640426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49292&attempt_id=28376331-b333-4306-818e-af99ed0da2da)

Attempted: libdrm

Partial log (click to expand)
```
shrinking /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin/bin/modetest
shrinking /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin/bin/proptest
shrinking /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin/bin/modeprint
shrinking /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin/bin/kms-universal-planes
shrinking /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin/bin/kms-steal-crtc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin/bin
patching script interpreter paths in /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin
checking for references to /build in /nix/store/smqpz9fv7zpyh3mi674fr9ha6gasc8y1-libdrm-2.4.96-bin...
/nix/store/pqvp8a3jk1d2r5s14448kxizj3caf89x-libdrm-2.4.96
```
