From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.7.1 -> 2.8.0
Date: Sat, 31 Mar 2018 09:01:40 +0000
Message-ID: <38194.c377678354@nixpkgs.nixlore.dev>
In-Reply-To: <38194@nixpkgs.nixlore.dev>
References: <38194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38194#issuecomment-377678354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38194&attempt_id=d6702ff0-5e28-4dd8-9024-3d53c1dd706a)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/bin/mbedtls_crypt_and_hash
shrinking /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/bin/mbedtls_aescrypt2
shrinking /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/lib/libmbedcrypto.so.1
shrinking /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/lib/libmbedx509.so.0
shrinking /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/lib/libmbedtls.so.10
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/lib  /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0/bin
patching script interpreter paths in /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0
checking for references to /build in /nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0...
/nix/store/dwsn456wfh9vj4vn17fj4b45sl3c14gg-mbedtls-2.8.0
```
