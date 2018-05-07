From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: remove darwin patch
Date: Mon, 07 May 2018 18:19:25 +0000
Message-ID: <40137.c387155841@nixpkgs.nixlore.dev>
In-Reply-To: <40137@nixpkgs.nixlore.dev>
References: <40137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40137#issuecomment-387155841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40137&attempt_id=2ecfafcd-5ae7-4584-aaa1-9624a547ad53)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/bin/mbedtls_crypt_and_hash
shrinking /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/bin/mbedtls_aescrypt2
shrinking /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/lib/libmbedcrypto.so.2
shrinking /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/lib/libmbedx509.so.0
shrinking /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/lib/libmbedtls.so.10
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/lib  /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0/bin
patching script interpreter paths in /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0
checking for references to /build in /nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0...
/nix/store/sc3f4vly43565g0arrdkg15dr7nbawis-mbedtls-2.9.0
```
