From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: change extension .so -> .dylib on Darwin
Date: Tue, 20 Feb 2018 10:43:07 +0000
Message-ID: <35209.c366937812@nixpkgs.nixlore.dev>
In-Reply-To: <35209@nixpkgs.nixlore.dev>
References: <35209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35209#issuecomment-366937812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35209&attempt_id=66f2815e-8c54-43f0-8b01-e677ae176363)

Partial log (click to expand)
```
shrinking /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/bin/mbedtls_dtls_client
shrinking /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/bin/mbedtls_gen_entropy
shrinking /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/lib/libmbedcrypto.so.0
shrinking /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/lib/libmbedx509.so.0
shrinking /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/lib/libmbedtls.so.10
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/lib  /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1/bin 
patching script interpreter paths in /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1
checking for references to /tmp/nix-build-mbedtls-2.6.1.drv-0 in /nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1...
/nix/store/88bg0di1k2h9gbr4zr3qfmbrk1jaclkw-mbedtls-2.6.1
```
