From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: change extension .so -> .dylib on Darwin
Date: Tue, 20 Feb 2018 10:45:01 +0000
Message-ID: <35209.c366938289@nixpkgs.nixlore.dev>
In-Reply-To: <35209@nixpkgs.nixlore.dev>
References: <35209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35209#issuecomment-366938289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35209&attempt_id=b64983c1-250b-4eb5-99dc-4508fb6159e1)

Partial log (click to expand)
```
shrinking /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/bin/mbedtls_crypt_and_hash
shrinking /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/bin/mbedtls_aescrypt2
shrinking /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/lib/libmbedcrypto.so.0
shrinking /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/lib/libmbedx509.so.0
shrinking /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/lib/libmbedtls.so.10
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/lib  /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1/bin
patching script interpreter paths in /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1
checking for references to /build in /nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1...
/nix/store/ij15w0hyh71lzcnc8ff8bx0i6hm7zdqr-mbedtls-2.6.1
```
