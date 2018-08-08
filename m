From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobby5: fix build
Date: Wed, 08 Aug 2018 01:18:17 +0000
Message-ID: <44651.c411252553@nixpkgs.nixlore.dev>
In-Reply-To: <44651@nixpkgs.nixlore.dev>
References: <44651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44651#issuecomment-411252553
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44651&attempt_id=2ec911b8-d421-4ef8-8092-0d03c42f7020)

Attempted: libinfinity

The following builds were skipped because they don't evaluate on x86_64-darwin: gobby5

Partial log (click to expand)
```
Command '[u'/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1/libinfinity/tmp-introspectuI6Mo1/Infinity-0.7', u'--introspect-dump=/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1/libinfinity/tmp-introspectuI6Mo1/functions.txt,/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1/libinfinity/tmp-introspectuI6Mo1/dump.xml']' returned non-zero exit status -11
make[3]: *** [/nix/store/zhrmdbcq2gx1qlcdffsrmraxaiy92xr5-gobject-introspection-1.56.0/share/gobject-introspection-1.0/Makefile.introspection:160: Infinity-0.7.gir] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1/libinfinity'
make[2]: *** [Makefile:773: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1/libinfinity'
make[1]: *** [Makefile:533: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-libinfinity-0.7.1.drv-0/libinfinity-0.7.1'
make: *** [Makefile:434: all] Error 2
builder for '/nix/store/5jmnimx13lxghg5phmaixkh8klxprsw4-libinfinity-0.7.1.drv' failed with exit code 2
error: build of '/nix/store/5jmnimx13lxghg5phmaixkh8klxprsw4-libinfinity-0.7.1.drv' failed
```
