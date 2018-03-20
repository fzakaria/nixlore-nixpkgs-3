From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.base: 1.24.9 -> 1.25.1
Date: Tue, 20 Mar 2018 10:07:57 +0000
Message-ID: <37428.c374541814@nixpkgs.nixlore.dev>
In-Reply-To: <37428@nixpkgs.nixlore.dev>
References: <37428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37428#issuecomment-374541814
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37428&attempt_id=ab02f558-865f-42f0-b4b2-6010d1e51f2c)

Attempted: gnustep.base

Partial log (click to expand)
```
1 warning generated.
[ 99%] Linking C executable PropertyIntrospectionTest2
[100%] Linking C executable PropertyIntrospectionTest2_optimised
[100%] Built target PropertyIntrospectionTest2
[100%] Built target PropertyIntrospectionTest2_optimised
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/z1fwzc7z5dbdib44bzjplxw0f4nllwkl-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/y98fp57cys3drj07jwwa2dm1vrighn6k-gnustep-make-2.6.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wcnmnpyzg7pdc2nk8xpdq51gmkj7ckw7-gnustep-base-1.25.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wcnmnpyzg7pdc2nk8xpdq51gmkj7ckw7-gnustep-base-1.25.1.drv' failed
```
