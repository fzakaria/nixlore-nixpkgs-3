From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mbedtls: cmake&ninja, threading, clean-up; hiawatha: options, Nix mbedtls
Date: Sat, 09 Jun 2018 17:28:43 +0000
Message-ID: <41722.c395985794@nixpkgs.nixlore.dev>
In-Reply-To: <41722@nixpkgs.nixlore.dev>
References: <41722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41722#issuecomment-395985794
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41722&attempt_id=efdbdfa9-2e7b-4843-ba8d-c2de6609efa7)

Attempted: mbedtls

Partial log (click to expand)
```
shrinking /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/bin/crl_app
shrinking /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/bin/rsa_sign
shrinking /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/bin/dtls_server
shrinking /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/lib/libmbedcrypto.so.2.10.0
shrinking /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/lib/libmbedx509.so.2.10.0
shrinking /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/lib/libmbedtls.so.2.10.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/lib  /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0/bin
patching script interpreter paths in /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0
checking for references to /build in /nix/store/34x4h1y0cdax58vyv3inj1hr6vag5iqk-mbedtls-2.10.0...
```
