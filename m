From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.9.0 -> 2.10.0
Date: Fri, 08 Jun 2018 10:32:26 +0000
Message-ID: <41669.c395721141@nixpkgs.nixlore.dev>
In-Reply-To: <41669@nixpkgs.nixlore.dev>
References: <41669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41669#issuecomment-395721141
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41669&attempt_id=d6d1136b-1fe4-4640-ab7f-26e30ca122fb)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/bin/mbedtls_crypt_and_hash
shrinking /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/bin/mbedtls_aescrypt2
shrinking /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/lib/libmbedcrypto.so.2
shrinking /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/lib/libmbedx509.so.0
shrinking /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/lib/libmbedtls.so.10
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/lib  /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0/bin
patching script interpreter paths in /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0
checking for references to /build in /nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0...
/nix/store/7sappflz76sfxjp6n9ncgwnr45xr7307-mbedtls-2.10.0
```
