From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] olm: 2.2.1 -> 2.3.0
Date: Wed, 11 Jul 2018 09:26:33 +0000
Message-ID: <43329.c404104969@nixpkgs.nixlore.dev>
In-Reply-To: <43329@nixpkgs.nixlore.dev>
References: <43329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43329#issuecomment-404104969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43329&attempt_id=f458e06a-0ec1-48dd-86ae-a07a3945f891)

Attempted: weechat-matrix-bridge

Partial log (click to expand)
```
  ^~~~~
ffi.c:3243:3: error: #error
 # error
   ^~~~~
make[1]: *** [Makefile:41: ffi.o] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:15: all] Error 2
builder for '/nix/store/vbcf4l83mpcv9qsj047zmrlav5akxfdq-luaffi-2013-11-08.drv' failed with exit code 2
cannot build derivation '/nix/store/yngnvyq97zcqia7mvccn9zssc8gpy4k3-weechat-matrix-bridge-2018-01-10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/yngnvyq97zcqia7mvccn9zssc8gpy4k3-weechat-matrix-bridge-2018-01-10.drv' failed
```
