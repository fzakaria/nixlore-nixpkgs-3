From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] avr: use new cross compilation infrastructure
Date: Sat, 20 Oct 2018 20:46:20 +0000
Message-ID: <48286.c431616782@nixpkgs.nixlore.dev>
In-Reply-To: <48286@nixpkgs.nixlore.dev>
References: <48286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48286#issuecomment-431616782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48286&attempt_id=98731c12-76b3-4327-a976-ca3638ecf49e)

Attempted: dfu-programmer, gcc, newlib, stdenv

The following builds were skipped because they don't evaluate on x86_64-darwin: avrdudess, opentx, qmk_firmware

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.drv-0/newlib-3.0.0/etc'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-newlib-3.0.0.drv-0/newlib-3.0.0'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/ggz078k77gdn4j95ld64lzwrqxbh41dr-newlib-3.0.0
/nix/store/qx9jfm08jrc1ig02icfgknph3i9rwny1-dfu-programmer-0.7.2
/nix/store/xs8x90rif8vp3ymhdyqpc66cx0l7s2c9-gcc-wrapper-7.3.0
/nix/store/ggz078k77gdn4j95ld64lzwrqxbh41dr-newlib-3.0.0
/nix/store/8qai18dv0nqyw6s61g9p91n8684rnlg8-stdenv-darwin
```
