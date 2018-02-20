From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: change extension .so -> .dylib on Darwin
Date: Tue, 20 Feb 2018 10:43:38 +0000
Message-ID: <35209.c366937965@nixpkgs.nixlore.dev>
In-Reply-To: <35209@nixpkgs.nixlore.dev>
References: <35209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35209#issuecomment-366937965
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35209&attempt_id=7dc7be67-1523-4073-9f01-19a29ca7cd02)

Partial log (click to expand)
```
test_suite_xtea ................................................... PASS
------------------------------------------------------------------------
PASSED (60 suites, 6109 tests run)
installing
install flags: install SHELL=/nix/store/19cc89zq5n68ibr53izy4zgcr5qg2rza-bash-4.4-p12/bin/bash SHARED=1 DLEXT=dylib DESTDIR=\$\{out\}
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/591w2cz2s6cabii39pm05h0405x1960s-mbedtls-2.6.1/lib  /nix/store/591w2cz2s6cabii39pm05h0405x1960s-mbedtls-2.6.1/bin
patching script interpreter paths in /nix/store/591w2cz2s6cabii39pm05h0405x1960s-mbedtls-2.6.1
/nix/store/591w2cz2s6cabii39pm05h0405x1960s-mbedtls-2.6.1
```
