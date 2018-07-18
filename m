From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 21:51:41 +0000
Message-ID: <43719.c406085713@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406085713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=75a7a791-002e-4edc-9e11-280c26fb3445)

Attempted: npth, gnupg

Partial log (click to expand)
```
cannot build derivation '/nix/store/ib8lpq5r2g97y2hsz4rj1p6lgqb7m0i8-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rv7bwbwq0cl6qlfyk3ky6q8cqp1vdbm0-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kswcd3if72zjsm12b7dvc1mpfvr4h4y7-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/p7i8rc6khc03pix1srmrfw206rfz4srr-apple-framework-AudioUnit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/nijqd7mjxp8fh5zgvhnzd92ssqf9lfjn-apple-framework-AudioToolbox.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gascky6diysaz3ixc5zryhrismvf9rb0-apple-framework-AppKit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/88qyip1mhrqaa1z54j4r9kqdwbdr5f07-apple-framework-Cocoa.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nckfij6jrxm0ka89q4asaqjl55d8wm8b-pinentry-mac-0.9.4.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/b3chajaw0yciswgj8mhsrh4znq2cywj1-gnupg-2.2.8.drv': 15 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/b3chajaw0yciswgj8mhsrh4znq2cywj1-gnupg-2.2.8.drv', '/nix/store/z3qp0pcvhavph0lknpqxnxd44p90lq61-npth-1.6.drv' failed
```
