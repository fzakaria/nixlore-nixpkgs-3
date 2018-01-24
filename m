From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages update: asn1ate and asn2quickder
Date: Wed, 24 Jan 2018 16:26:06 +0000
Message-ID: <34161.r91238540@nixpkgs.nixlore.dev>
In-Reply-To: <34161@nixpkgs.nixlore.dev>
References: <34161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34161#pullrequestreview-91238540
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
Skipped ASN.1 header file generation for rfc2578.asn1
rm -f quick-der
ln -s . quick-der
Skipped compilation of skipped header files
install: cannot stat 'rfc3280.h': No such file or directory
make[1]: *** [Makefile:39: install] Error 1
make[1]: Leaving directory '/build/source/rfc'
make: *** [Makefile:20: install] Error 2
builder for '/nix/store/aqy0wjncd0f4g5qzzjh2iwqqhjrxw3nm-quickder-1.0-RC2.drv' failed with exit code 2
error: build of '/nix/store/aqy0wjncd0f4g5qzzjh2iwqqhjrxw3nm-quickder-1.0-RC2.drv' failed
```
