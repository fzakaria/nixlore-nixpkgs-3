From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.11.0 -> 2.12.0
Date: Wed, 08 Aug 2018 19:18:46 +0000
Message-ID: <44741.c411521329@nixpkgs.nixlore.dev>
In-Reply-To: <44741@nixpkgs.nixlore.dev>
References: <44741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44741#issuecomment-411521329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44741&attempt_id=84d9dbfc-43d2-4dbe-8470-a69b2114797f)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/bin/crl_app
shrinking /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/bin/rsa_sign
shrinking /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/bin/dtls_server
shrinking /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/lib/libmbedx509.so.2.12.0
shrinking /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/lib/libmbedcrypto.so.2.12.0
shrinking /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/lib/libmbedtls.so.2.12.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/lib  /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0/bin
patching script interpreter paths in /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0
checking for references to /build in /nix/store/pzvl778g1gf9jlqfqmz6wrrn4n836ap6-mbedtls-2.12.0...
```
