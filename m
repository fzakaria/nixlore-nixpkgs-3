From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.gui: 0.25.0 -> 0.26.2
Date: Sun, 25 Mar 2018 21:43:48 +0000
Message-ID: <37800.c376006073@nixpkgs.nixlore.dev>
In-Reply-To: <37800@nixpkgs.nixlore.dev>
References: <37800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37800#issuecomment-376006073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37800&attempt_id=b2c67eca-5fb7-46b9-b31b-ce99ece42a34)

Attempted: gnustep.gui

Partial log (click to expand)
```
[100%] Linking C executable PropertyIntrospectionTest2_optimised
[100%] Linking C executable PropertyIntrospectionTest2
[100%] Built target PropertyIntrospectionTest2_optimised
[100%] Built target PropertyIntrospectionTest2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/67hg6jqwn1q9giand644656xicadz35x-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/j3y6m8zh4zlnjc3vyiw8316dvvylc27w-gnustep-make-2.6.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2k5gxp6z6cfa6pnqk5z3z4nqkpjik45c-gnustep-base-1.25.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q5npjr6rybfmf0mviddskb2xz5bp7206-gnustep-gui-0.26.2.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/q5npjr6rybfmf0mviddskb2xz5bp7206-gnustep-gui-0.26.2.drv' failed
```
