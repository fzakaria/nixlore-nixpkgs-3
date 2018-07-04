From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.9 -> 1.10
Date: Wed, 04 Jul 2018 13:55:31 +0000
Message-ID: <42948.c402486439@nixpkgs.nixlore.dev>
In-Reply-To: <42948@nixpkgs.nixlore.dev>
References: <42948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42948#issuecomment-402486439
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42948&attempt_id=6276fa40-ec28-4308-96e3-2ebd1246947c)

Attempted: shared-mime-info

Partial log (click to expand)
```
cannot build derivation '/nix/store/xvsa61jmxlar1f9ji6qqmc9gsqzp8pfp-perl-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/2v4w7s1xhqx07skjzy17z6f87ans40d8-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/lhkrzrf0md733rysx7zlp0kf1rhgakh2-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y334i4r5yi96ijdwj3ycmghzb045dc4w-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hv5cdflamilmbcd1paz1gda958nlh8zf-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/sdhfbwdny4nnvp89wma44hr84hn15lyk-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/bpkz5kfzdp21cwkywwk5wxbkcgx83yzy-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/jdpbs7dkvcfvngh2bzfrbbz7355wg3wk-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pqgg0j28mdnz7211m19jlphlmzyx3r2l-shared-mime-info-1.10.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/pqgg0j28mdnz7211m19jlphlmzyx3r2l-shared-mime-info-1.10.drv' failed
```
