From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.fido2: 0.3.0 -> 0.4.0
Date: Wed, 24 Oct 2018 16:22:45 +0000
Message-ID: <49041.c432727401@nixpkgs.nixlore.dev>
In-Reply-To: <49041@nixpkgs.nixlore.dev>
References: <49041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49041#issuecomment-432727401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49041&attempt_id=9469dd58-f44f-40a2-aa59-ed93167201c4)

Attempted: python36Packages.fido2

Partial log (click to expand)
```
Requirement already satisfied: cffi!=1.11.3,>=1.7 in /nix/store/qdgzqbwjp926yf8hkv7pdrl6p1ds39dr-python3.6-cffi-1.11.5/lib/python3.6/site-packages (from cryptography>=1.0->fido2==0.4.0) (1.11.5)
Requirement already satisfied: pycparser in /nix/store/2gwhdxbcic1qdplkshh8z542zp1c4fng-python3.6-pycparser-2.18/lib/python3.6/site-packages (from cffi!=1.11.3,>=1.7->cryptography>=1.0->fido2==0.4.0) (2.18)
Installing collected packages: fido2
Successfully installed fido2-0.4.0
/private/tmp/nix-build-python3.6-fido2-0.4.0.drv-0/fido2-0.4.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/knxv5xn6akrrsiy7bhbzr90y61z9dn4x-python3.6-fido2-0.4.0/lib
patching script interpreter paths in /nix/store/knxv5xn6akrrsiy7bhbzr90y61z9dn4x-python3.6-fido2-0.4.0
/nix/store/knxv5xn6akrrsiy7bhbzr90y61z9dn4x-python3.6-fido2-0.4.0
```
