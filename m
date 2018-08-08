From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.11.0 -> 2.12.0
Date: Wed, 08 Aug 2018 19:35:38 +0000
Message-ID: <44741.c411526039@nixpkgs.nixlore.dev>
In-Reply-To: <44741@nixpkgs.nixlore.dev>
References: <44741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44741#issuecomment-411526039
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44741&attempt_id=56657077-ffec-40d9-8765-afa7689603bf)

Attempted: mbedtls

Partial log (click to expand)
```
-- Installing: /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/bin/req_app
-- Installing: /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/bin/cert_req
-- Installing: /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/bin/cert_write
-- Installing: /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/bin/strerror
-- Installing: /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/bin/pem2der
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/lib  /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0/bin
patching script interpreter paths in /nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0
/nix/store/ijv6jid879521r0jamlp74245xx7cs3j-mbedtls-2.12.0
```
