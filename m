From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Wed, 07 Nov 2018 10:03:16 +0000
Message-ID: <49806.c436570820@nixpkgs.nixlore.dev>
In-Reply-To: <49806@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#issuecomment-436570820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49806&attempt_id=b4213679-3808-4099-80aa-04618a248b59)

Attempted: falkon

Partial log (click to expand)
```
make[3]: *** [Makefile.gn_run:336: run_ninja] Error 1
make[3]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[2]: *** [Makefile:80: sub-gn_run-pro-make_first] Error 2
make[2]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src/core'
make[1]: *** [Makefile:79: sub-core-make_first] Error 2
make[1]: Leaving directory '/build/qtwebengine-everywhere-src-5.11.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
builder for '/nix/store/ls9pcq6m945qkqy417sh79ynix1d9q57-qtwebengine-5.11.1.drv' failed with exit code 2
cannot build derivation '/nix/store/iz27aagagsnl9v5j6aaryqc8i4mspscn-falkon-3.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/iz27aagagsnl9v5j6aaryqc8i4mspscn-falkon-3.0.1.drv' failed
```
