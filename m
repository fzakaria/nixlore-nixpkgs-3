From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openimageio: 1.8.8 -> 1.8.9
Date: Thu, 29 Mar 2018 20:35:54 +0000
Message-ID: <38069.c377364197@nixpkgs.nixlore.dev>
In-Reply-To: <38069@nixpkgs.nixlore.dev>
References: <38069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38069#issuecomment-377364197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38069&attempt_id=76443e58-1080-4afd-b654-30af86dc41c4)

Attempted: openimageio

Partial log (click to expand)
```
class mem_usage;
^~~~~
struct
In file included from ../../gcc-6.4.0/gcc/cp/lambda.c:29:
In file included from ../../gcc-6.4.0/gcc/cgraph.h:24:
building of '/nix/store/655m2xvah5yxf1q8dqc048m5afb5yipq-gcc-6.4.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/d9kb443jhk9lqqdy1vkcjdywbf815v53-gcc-wrapper-6.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/92rsh6yn6dfgpwj91fa4apzfnjcsl4sb-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wwd5qvjp02y5c2xym00lxf1j9j977kw2-openimageio-1.8.9.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wwd5qvjp02y5c2xym00lxf1j9j977kw2-openimageio-1.8.9.drv' failed
```
