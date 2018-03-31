From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.7.1 -> 2.8.0
Date: Sat, 31 Mar 2018 08:58:46 +0000
Message-ID: <38194.c377678201@nixpkgs.nixlore.dev>
In-Reply-To: <38194@nixpkgs.nixlore.dev>
References: <38194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38194#issuecomment-377678201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38194&attempt_id=f050c323-647b-4579-a833-bb42c60d15fc)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/bin/mbedtls_cert_app
shrinking /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/bin/mbedtls_cert_req
shrinking /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/bin/mbedtls_cert_write
shrinking /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/bin/mbedtls_crl_app
shrinking /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/bin/mbedtls_req_app
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/lib  /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0/bin
patching script interpreter paths in /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0
checking for references to /build in /nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0...
/nix/store/x57v8nrdybz3s7r1m45cszyv2057qipx-mbedtls-2.8.0
```
