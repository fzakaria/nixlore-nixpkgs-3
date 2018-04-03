From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: No more darwin conditionals
Date: Tue, 03 Apr 2018 18:16:21 +0000
Message-ID: <38399.c378346457@nixpkgs.nixlore.dev>
In-Reply-To: <38399@nixpkgs.nixlore.dev>
References: <38399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38399#issuecomment-378346457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38399&attempt_id=0ee4acca-9d84-4978-ba79-e7db7f993182)

Attempted: binutils

Partial log (click to expand)
```
Creating Perl synonyms
Writing tables
Making pod file
Making test script
Updating 'mktables.lst'
builder for '/nix/store/2yd6r3q8waq4rdnkvrgbh8visw7a2hl3-perl-5.24.3.drv' failed with exit code 2
cannot build derivation '/nix/store/zgaw3g72l4argrgb6xrcwgx63s8c6fxv-bison-3.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l8gh4lfg56lhi450lr037152sx0ddawz-binutils-2.30.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ajpb0pf9xlv2krxbf9fzr0z5vvhh37az-binutils-wrapper-2.30.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ajpb0pf9xlv2krxbf9fzr0z5vvhh37az-binutils-wrapper-2.30.drv' failed
```
