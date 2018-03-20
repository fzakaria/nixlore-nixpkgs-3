From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep.back: 0.25.0 -> 0.26.2
Date: Tue, 20 Mar 2018 09:53:31 +0000
Message-ID: <37425.c374537513@nixpkgs.nixlore.dev>
In-Reply-To: <37425@nixpkgs.nixlore.dev>
References: <37425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37425#issuecomment-374537513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37425&attempt_id=c0c23cce-f9a7-45c2-8571-6e61ceeda73a)

Attempted: gnustep.back

Partial log (click to expand)
```
[100%] Linking C executable PropertyIntrospectionTest2
[100%] Built target PropertyIntrospectionTest2_optimised
[100%] Built target PropertyIntrospectionTest2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/z1fwzc7z5dbdib44bzjplxw0f4nllwkl-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/y98fp57cys3drj07jwwa2dm1vrighn6k-gnustep-make-2.6.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/daf0jy03khdg8v24jyya591qjh7lnyxk-gnustep-base-1.24.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f5rx3jmy2kq563q6mji0rwx738ccpjn2-gnustep-gui-0.25.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mbldwxpg16n7ifgrdzkxcr787957nng0-gnustep-back-0.26.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/mbldwxpg16n7ifgrdzkxcr787957nng0-gnustep-back-0.26.2.drv' failed
```
