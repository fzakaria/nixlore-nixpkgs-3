From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.11.0 -> 2.12.0
Date: Wed, 08 Aug 2018 19:44:41 +0000
Message-ID: <44741.c411528710@nixpkgs.nixlore.dev>
In-Reply-To: <44741@nixpkgs.nixlore.dev>
References: <44741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44741#issuecomment-411528710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44741&attempt_id=b8299659-a5d4-4d92-9c5b-f5d3aca2e34d)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/bin/crypt_and_hash
shrinking /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/bin/aescrypt2
shrinking /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/lib/libmbedcrypto.so.2.12.0
shrinking /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/lib/libmbedx509.so.2.12.0
shrinking /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/lib/libmbedtls.so.2.12.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/lib  /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0/bin
patching script interpreter paths in /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0
checking for references to /build in /nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0...
/nix/store/b9hb5skcb3yh437l1mhaaxc7x8rqwfkm-mbedtls-2.12.0
```
