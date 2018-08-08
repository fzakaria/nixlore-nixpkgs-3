From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.24 -> 1.25
Date: Wed, 08 Aug 2018 18:24:44 +0000
Message-ID: <44727.c411504777@nixpkgs.nixlore.dev>
In-Reply-To: <44727@nixpkgs.nixlore.dev>
References: <44727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44727#issuecomment-411504777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44727&attempt_id=560d90a0-a7cf-4817-a14d-7c202a598c76)

Attempted: pkcs11helper

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/mkdir -p '/nix/store/851ff0dw0gx2ks3h9ndk4zpgx2dy4cp6-pkcs11-helper-1.25/share/doc/pkcs11-helper'
 /nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin/install -c -m 644 README COPYING.GPL COPYING.BSD COPYING '/nix/store/851ff0dw0gx2ks3h9ndk4zpgx2dy4cp6-pkcs11-helper-1.25/share/doc/pkcs11-helper'
make[2]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.25.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.25.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/851ff0dw0gx2ks3h9ndk4zpgx2dy4cp6-pkcs11-helper-1.25/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/851ff0dw0gx2ks3h9ndk4zpgx2dy4cp6-pkcs11-helper-1.25/lib
patching script interpreter paths in /nix/store/851ff0dw0gx2ks3h9ndk4zpgx2dy4cp6-pkcs11-helper-1.25
```
