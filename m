From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Sun, 04 Mar 2018 14:29:28 +0000
Message-ID: <36108.c370233408@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-370233408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=90cd83af-5ff8-4c7c-917e-089e8b47ae0c)

Partial log (click to expand)
```
running build_ext
make: 'libminiupnpc.a' is up to date.
copying build/lib.linux-x86_64-3.6/miniupnpc.cpython-36m-x86_64-linux-gnu.so -> 

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
/nix/store/ky72ldv721s4n7lz5s9z3r4jvyggsc7g-python2.7-miniupnpc-2.0.2
/nix/store/x0kaf5fpbqhr5gv2c70g589y1q582fvp-python3.6-miniupnpc-2.0.2
```
