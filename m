From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Wed, 28 Nov 2018 04:49:41 +0000
Message-ID: <51161.c442318822@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-442318822
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51161&attempt_id=9a1dd25d-db4d-4887-9c6f-81177bdabfde)

Attempted: palemoon

Partial log (click to expand)
```
 0:52.55 DEBUG: configure:13169: checking MOZ_GIO_CFLAGS
 0:52.55 DEBUG: configure:13174: checking MOZ_GIO_LIBS
 0:52.56 DEBUG: configure:13249: checking for gconf-2.0 >= 1.2.1 gobject-2.0
 0:52.56 DEBUG: configure: error: * * * Could not find gconf-2.0
 0:52.56 ERROR: old-configure failed
 0:52.60 *** Fix above errors and then restart with\
 0:52.60                "/nix/store/b4h22fjd7hsvsb3r07mnqy1v8kjf84n4-gnumake-4.2.1/bin/make -f client.mk build"
 0:52.60 make: *** [client.mk:378: configure] Error 1
builder for '/nix/store/b1cff6iqpkv72nhfsf8ssb767zlipk3b-palemoon-28.2.1.drv' failed with exit code 2
error: build of '/nix/store/b1cff6iqpkv72nhfsf8ssb767zlipk3b-palemoon-28.2.1.drv' failed
```
