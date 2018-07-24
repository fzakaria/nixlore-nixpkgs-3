From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: use tested version when `doCheckByDefault` is set
Date: Tue, 24 Jul 2018 01:25:16 +0000
Message-ID: <43702.c407249971@nixpkgs.nixlore.dev>
In-Reply-To: <43702@nixpkgs.nixlore.dev>
References: <43702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43702#issuecomment-407249971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43702&attempt_id=16cac671-7360-4521-802a-70fe10eb4f7a)

Attempted: glib

Partial log (click to expand)
```
cannot build derivation '/nix/store/8z8b1g80q89v61zdlnhdqwi49c7v57sq-python2.7-setuptools-39.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/94vrnwwsgssr9kcy2c0myvg243hvl5mi-linux-pam-1.3.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2ixfncxwb6skrq9d0pxrgj13i1z22gz8-perl-libwww-perl-6.34.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/pl0zlh4rpcwd498488i4wnhzra6bi0xd-perl-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0ldv0476visrcxanvkahq6ncjmyg3f04-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/d15s0ydd3irvjzqps80irsmz0l75k4xq-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/bzmzlgkhpvd9iq2rs87400c8i96r4zlz-shadow-4.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/ck61h857dkj1fbd6vww0fzfnjz322lkz-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pfr677nyvayvfw6fq2aq8a9859cagqdc-glib-2.56.0.drv': 11 dependencies couldn't be built
error: build of '/nix/store/pfr677nyvayvfw6fq2aq8a9859cagqdc-glib-2.56.0.drv' failed
```
