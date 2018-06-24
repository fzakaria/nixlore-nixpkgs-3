From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.10.0 -> 2.11.0
Date: Sun, 24 Jun 2018 04:04:25 +0000
Message-ID: <42482.c399727304@nixpkgs.nixlore.dev>
In-Reply-To: <42482@nixpkgs.nixlore.dev>
References: <42482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42482#issuecomment-399727304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42482&attempt_id=89e3200f-edec-4f7d-b6ed-e37ece56392e)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/bin/mbedtls_dh_client
shrinking /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/bin/mbedtls_udp_proxy
shrinking /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/lib/libmbedx509.so.0
shrinking /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/lib/libmbedcrypto.so.3
shrinking /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/lib/libmbedtls.so.11
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/lib  /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0/bin
patching script interpreter paths in /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0
checking for references to /build in /nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0...
/nix/store/7v9kbq1jdq2w3qkcilfm90dahminzbwc-mbedtls-2.11.0
```
