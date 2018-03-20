From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.gorm: 1.2.22 -> 1.2.23
Date: Tue, 20 Mar 2018 10:36:40 +0000
Message-ID: <37430.c374549988@nixpkgs.nixlore.dev>
In-Reply-To: <37430@nixpkgs.nixlore.dev>
References: <37430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37430#issuecomment-374549988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37430&attempt_id=0a611a7a-e4fb-4429-a998-8202a294c08b)

Attempted: gnustep.gorm

Partial log (click to expand)
```
[100%] Built target PropertyIntrospectionTest2
[100%] Built target PropertyIntrospectionTest2_optimised
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/z1fwzc7z5dbdib44bzjplxw0f4nllwkl-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/y98fp57cys3drj07jwwa2dm1vrighn6k-gnustep-make-2.6.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/daf0jy03khdg8v24jyya591qjh7lnyxk-gnustep-base-1.24.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f5rx3jmy2kq563q6mji0rwx738ccpjn2-gnustep-gui-0.25.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xb2rzkkhyrcqqx76h7n2x3gb04wqf8k5-gnustep-back-0.25.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/76l1bap8nbfppr9zqfnqb8p6n6w2v2sz-gorm-1.2.23.drv': 4 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/76l1bap8nbfppr9zqfnqb8p6n6w2v2sz-gorm-1.2.23.drv' failed
```
