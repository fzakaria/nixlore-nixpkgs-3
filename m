From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] facette: 0.4.0 -> 0.4.1
Date: Mon, 20 Aug 2018 09:49:19 +0000
Message-ID: <45372.c414260614@nixpkgs.nixlore.dev>
In-Reply-To: <45372@nixpkgs.nixlore.dev>
References: <45372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45372#issuecomment-414260614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45372&attempt_id=c16f52f9-5f13-4a72-a034-94464f938694)

Attempted: facette

Partial log (click to expand)
```
npm ERR! network
npm ERR! network If you are behind a proxy, please make sure that the
npm ERR! network 'proxy' config is set properly.  See: 'npm help config'

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/npm-1000/.npm/_logs/2018-08-20T09_49_17_946Z-debug.log
result: fail
make: *** [Makefile:153: node_modules] Error 1
builder for '/nix/store/xr50yxa2ca2yfcasdzgqwlr4z28d9m1w-facette-0.4.1.drv' failed with exit code 2
error: build of '/nix/store/xr50yxa2ca2yfcasdzgqwlr4z28d9m1w-facette-0.4.1.drv' failed
```
