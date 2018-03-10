From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-color-manager: init at 3.26.0
Date: Sat, 10 Mar 2018 04:55:01 +0000
Message-ID: <36728.c372002908@nixpkgs.nixlore.dev>
In-Reply-To: <36728@nixpkgs.nixlore.dev>
References: <36728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36728#issuecomment-372002908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36728&attempt_id=2d858d25-4e64-47e0-99d0-04b6979c3a79)

Partial log (click to expand)
```
make[3]: *** Waiting for unfinished jobs....
make[3]: Leaving directory '/build/gnome-online-accounts-3.26.2/doc'
make[2]: *** [Makefile:696: all-recursive] Error 1
make[2]: Leaving directory '/build/gnome-online-accounts-3.26.2/doc'
make[1]: *** [Makefile:514: all-recursive] Error 1
make[1]: Leaving directory '/build/gnome-online-accounts-3.26.2'
make: *** [Makefile:446: all] Error 2
builder for '/nix/store/27dpfacdqdqcb0f8jdk7hy4zsi1wjmam-gnome-online-accounts-3.26.2.drv' failed with exit code 2
cannot build derivation '/nix/store/w2nqdcblnlgikspax8i369sbqhx7ch2v-gnome-control-center-3.26.2.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/w2nqdcblnlgikspax8i369sbqhx7ch2v-gnome-control-center-3.26.2.drv', '/nix/store/xydppphm96z723lqvc2ylnbvks2gypxa-gnome-color-manager-3.26.0.drv' failed
```
