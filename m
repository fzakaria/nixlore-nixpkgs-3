From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkcs11helper: 1.23 -> 1.24
Date: Tue, 19 Jun 2018 10:46:29 +0000
Message-ID: <42221.c398356454@nixpkgs.nixlore.dev>
In-Reply-To: <42221@nixpkgs.nixlore.dev>
References: <42221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42221#issuecomment-398356454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42221&attempt_id=dae6319e-3d64-4693-aac2-f9784f377336)

Attempted: pkcs11helper

Partial log (click to expand)
```
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/mkdir -p '/nix/store/wgbfqs6f06v6f1c47ykwsix9km9ah61a-pkcs11-helper-1.24/share/doc/pkcs11-helper'
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c -m 644 README COPYING.GPL COPYING.BSD COPYING '/nix/store/wgbfqs6f06v6f1c47ykwsix9km9ah61a-pkcs11-helper-1.24/share/doc/pkcs11-helper'
make[2]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.24.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-pkcs11-helper-1.24.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/wgbfqs6f06v6f1c47ykwsix9km9ah61a-pkcs11-helper-1.24/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wgbfqs6f06v6f1c47ykwsix9km9ah61a-pkcs11-helper-1.24/lib
patching script interpreter paths in /nix/store/wgbfqs6f06v6f1c47ykwsix9km9ah61a-pkcs11-helper-1.24
/nix/store/wgbfqs6f06v6f1c47ykwsix9km9ah61a-pkcs11-helper-1.24
```
