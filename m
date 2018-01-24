From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Wed, 24 Jan 2018 11:14:29 +0000
Message-ID: <34161.r91140664@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#pullrequestreview-91140664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
Skipped ASN.1 header file generation for rfc2578.asn1
rm -f quick-der
ln -s . quick-der
Skipped compilation of skipped header files
install: cannot stat 'rfc3280.h': No such file or directory
make[1]: *** [Makefile:39: install] Error 1
make[1]: Leaving directory '/tmp/nix-build-quickder-1.0-RC2.drv-0/source/rfc'
make: *** [Makefile:20: install] Error 2
builder for ‘/nix/store/c82bfpjpiizfmxg90qymz9gkm5xb4rkl-quickder-1.0-RC2.drv’ failed with exit code 2
error: build of ‘/nix/store/c82bfpjpiizfmxg90qymz9gkm5xb4rkl-quickder-1.0-RC2.drv’ failed
```
