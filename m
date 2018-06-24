From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.10.0 -> 2.11.0
Date: Sun, 24 Jun 2018 04:15:50 +0000
Message-ID: <42482.c399727704@nixpkgs.nixlore.dev>
In-Reply-To: <42482@nixpkgs.nixlore.dev>
References: <42482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42482#issuecomment-399727704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42482&attempt_id=25cd4e67-1364-4d12-8938-ce717b4751f5)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/bin/mbedtls_crypt_and_hash
shrinking /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/bin/mbedtls_aescrypt2
shrinking /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/lib/libmbedcrypto.so.3
shrinking /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/lib/libmbedx509.so.0
shrinking /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/lib/libmbedtls.so.11
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/lib  /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0/bin
patching script interpreter paths in /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0
checking for references to /build in /nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0...
/nix/store/52nz5r0ys1i37ivy7br0niyldjq64k4q-mbedtls-2.11.0
```
