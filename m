From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update tryton 4 8
Date: Thu, 31 May 2018 07:06:51 +0000
Message-ID: <41280.c393430741@nixpkgs.nixlore.dev>
In-Reply-To: <41280@nixpkgs.nixlore.dev>
References: <41280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41280#issuecomment-393430741
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41280&attempt_id=1176abfe-665d-4903-b5c2-1192f8175c51)

Attempted: tryton, trytond

Partial log (click to expand)
```
make[2]: *** [Makefile:1018: test-inline-pixbufs.h] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gtk+-2.24.32.drv-0/gtk+-2.24.32/demos'
make[1]: *** [Makefile:733: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-gtk+-2.24.32.drv-0/gtk+-2.24.32'
make: *** [Makefile:625: all] Error 2
builder for '/nix/store/q3r1yrh0463vzjiamkkh7yqkf6iynm6l-gtk+-2.24.32.drv' failed with exit code 2
cannot build derivation '/nix/store/rx7kj50sf1jd8382knxaj2r1g0z4g9qj-python2.7-pygtk-2.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qcn01pmx7mb3s9dd1jbnywyah2c12pws-python2.7-GooCalendar-0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r7k24dqxnahxvj9za21zx0rjfx2fiixx-tryton-4.8.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/r7k24dqxnahxvj9za21zx0rjfx2fiixx-tryton-4.8.2.drv' failed
```
