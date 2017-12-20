From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termite: add patch to fix handling nix urls
Date: Wed, 20 Dec 2017 19:20:16 +0000
Message-ID: <32862.r84869732@nixpkgs.nixlore.dev>
In-Reply-To: <32862@nixpkgs.nixlore.dev>
References: <32862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32862#pullrequestreview-84869732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
checking if clang++ -std=gnu++11 supports flag -Wstrict-null-sentinel in envvar CXXFLAGS... no
checking if clang++ -std=gnu++11 supports flag -fno-rtti in envvar CXXFLAGS... yes
checking if clang++ -std=gnu++11 supports flag -fno-exceptions in envvar CXXFLAGS... yes
checking if clang++ -std=gnu++11 supports flag -fvisibility=hidden in envvar CXXFLAGS... yes
checking if clang++ -std=gnu++11 supports flag -fvisibility-inlines-hidden in envvar CXXFLAGS... yes
checking if clang supports "-Wl,-Bsymbolic-functions" flag... 
configure: error: -Bsymbolic requested but not supported by ld. Use --disable-Bsymbolic to disable
builder for ‘/nix/store/qkw167nbgm7dd9kljw306mcvznbx1fnr-vte-ng-0.50.2.a.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2m6wb4h3icn66ck9rf4r03psrg33sdbb-termite-13.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/2m6wb4h3icn66ck9rf4r03psrg33sdbb-termite-13.drv’ failed
```
