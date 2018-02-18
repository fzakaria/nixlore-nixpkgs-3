From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Sun, 18 Feb 2018 16:07:10 +0000
Message-ID: <34161.c366526439@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#issuecomment-366526439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34161&attempt_id=95129920-a0ac-43c1-a517-f0a96780904d)

Partial log (click to expand)
```
make[1]: *** Waiting for unfinished jobs....
[ 97%] Built target rfc4531_asn1_h
[ 98%] Build Python script rfc5805.py from ASN.1 spec
[ 98%] Built target rfc4120_asn1_h
[ 98%] Built target rfc5805_asn1_h
[ 98%] Built target kxover_asn1_h
[ 98%] Built target RemotePKCS11_asn1_h
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/8amsviz8pz2gjyd6mcad0k3wa62c4dpp-quickder-1.2-6.drv' failed with exit code 2
error: build of '/nix/store/8amsviz8pz2gjyd6mcad0k3wa62c4dpp-quickder-1.2-6.drv' failed
```
