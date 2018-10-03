From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libimagequant: init at 2.12.1
Date: Wed, 03 Oct 2018 08:26:20 +0000
Message-ID: <47500.c426552893@nixpkgs.nixlore.dev>
In-Reply-To: <47500@nixpkgs.nixlore.dev>
References: <47500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47500#issuecomment-426552893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47500&attempt_id=c6b7a164-45ae-4d73-9884-cfce919937e8)

Attempted: libimagequant

Partial log (click to expand)
```
install -m 644 imagequant.pc /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1/lib/pkgconfig/imagequant.pc
install -m 644 libimagequant.h /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1/include/libimagequant.h
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1
shrinking /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1/lib/libimagequant.so.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1/lib
patching script interpreter paths in /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1
checking for references to /build in /nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1...
/nix/store/jnp9ccsg1m63d46biacvcvrb5480dlag-libimagequant-2.12.1
```
