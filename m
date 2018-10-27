From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias (18.09)
Date: Sat, 27 Oct 2018 23:07:40 +0000
Message-ID: <49249.c433662637@nixpkgs.nixlore.dev>
In-Reply-To: <49249@nixpkgs.nixlore.dev>
References: <49249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49249#issuecomment-433662637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49249&attempt_id=fd380b95-3a3b-4475-87b9-32d6cb95475f)

Attempted: sage

Partial log (click to expand)
```
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/combinat/integer_lists/__init__.py
    [0 tests, 0.00 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/combinat/integer_lists/invlex.pxd
    [0 tests, 0.00 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/combinat/designs/group_divisible_designs.py
    [30 tests, 0.68 s]
sage -t --long /nix/store/9nix1fnsj56iqqcjavkar8gbjnic8djm-sage-src-8.3/src/sage/combinat/designs/difference_family.py
building of '/nix/store/f62gd531wlccg8m9n4g5n1az7x31l98b-sage-tests-8.3.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6n44ml2181cfqzam10dgk5q11xbd5v0h-sage-8.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6n44ml2181cfqzam10dgk5q11xbd5v0h-sage-8.3.drv' failed
```
