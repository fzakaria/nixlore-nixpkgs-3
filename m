From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: remove darwin patch
Date: Mon, 07 May 2018 18:37:53 +0000
Message-ID: <40137.c387161343@nixpkgs.nixlore.dev>
In-Reply-To: <40137@nixpkgs.nixlore.dev>
References: <40137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40137#issuecomment-387161343
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40137&attempt_id=87781247-5830-49b7-8733-b02d2bf2cfcd)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/bin/mbedtls_cert_app
shrinking /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/bin/mbedtls_cert_req
shrinking /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/bin/mbedtls_cert_write
shrinking /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/bin/mbedtls_crl_app
shrinking /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/bin/mbedtls_req_app
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/lib  /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0/bin
patching script interpreter paths in /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0
checking for references to /build in /nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0...
/nix/store/rmwwpxx74xkfxix4zq0vawggm6kv9ms8-mbedtls-2.9.0
```
