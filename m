From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libyaml-cpp: 0.5.3 -> 0.6.1
Date: Tue, 30 Jan 2018 16:50:20 +0000
Message-ID: <34426.r92635961@nixpkgs.nixlore.dev>
In-Reply-To: <34426@nixpkgs.nixlore.dev>
References: <34426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34426#pullrequestreview-92635961
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34426)

Partial log (click to expand)
```
libtool: link: cannot determine absolute directory name of `lib'
make[3]: *** [Makefile:544: libgeoipbackend.la] Error 1
make[3]: Leaving directory '/tmp/nix-build-powerdns-4.0.5.drv-0/pdns-4.0.5/modules/geoipbackend'
make[2]: *** [Makefile:491: all-recursive] Error 1
make[2]: Leaving directory '/tmp/nix-build-powerdns-4.0.5.drv-0/pdns-4.0.5/modules'
make[1]: *** [Makefile:539: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-powerdns-4.0.5.drv-0/pdns-4.0.5'
make: *** [Makefile:470: all] Error 2
builder for ‘/nix/store/y9c1q98c0rxmzkzz30888a4yhwb2pq46-powerdns-4.0.5.drv’ failed with exit code 2
error: build of ‘/nix/store/y9c1q98c0rxmzkzz30888a4yhwb2pq46-powerdns-4.0.5.drv’, ‘/nix/store/zqnfbclcg58dr3lpn86q5wi3apcanhgg-mongodb-3.4.10.drv’ failed
```
