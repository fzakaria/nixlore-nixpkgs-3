From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] innoextract: support extraction of multi-file archives
Date: Fri, 06 Apr 2018 10:23:28 +0000
Message-ID: <33999.c379213090@nixpkgs.nixlore.dev>
In-Reply-To: <33999@nixpkgs.nixlore.dev>
References: <33999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33999#issuecomment-379213090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33999&attempt_id=88ff8eec-8307-42c9-848f-3d769c6ce492)

Attempted: innoextract

Partial log (click to expand)
```
[100%] Linking C executable PropertyIntrospectionTest2_optimised
[100%] Built target PropertyIntrospectionTest2
[100%] Built target PropertyIntrospectionTest2_optimised
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/0f2nm4xy8asn6j6wxmxffp48w2m14h8v-libobjc2-1.8.1.drv' failed with exit code 2
cannot build derivation '/nix/store/3g1p81b5hmk602znqjw0h88vxjybybas-gnustep-make-2.6.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rawhpp6pjn6lqkm2hjgn25xq08h7dykm-gnustep-base-1.25.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0h137km1is67vpkz6k6373m9j3gsj2sc-unar-1.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/51wnly60nkzwhb5haq5p6lamly15dn79-innoextract-1.6.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/51wnly60nkzwhb5haq5p6lamly15dn79-innoextract-1.6.drv' failed
```
