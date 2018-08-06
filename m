From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Mon, 06 Aug 2018 19:15:22 +0000
Message-ID: <44564.c410821710@nixpkgs.nixlore.dev>
In-Reply-To: <44564@nixpkgs.nixlore.dev>
References: <44564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44564#issuecomment-410821710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44564&attempt_id=1cfb73c5-04d5-48a8-b255-f71691896447)

Attempted: gdb

Partial log (click to expand)
```
cannot build derivation '/nix/store/3h8803967yshhwa4ldhj6w2cgwimcz2q-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/q4rsxgjqhn90l9zprxafwf2yrb3gwc93-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/p2pmxx6zlkm293dlivk87syjywq6a4my-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/gprs3gk48pmrdk7rmmrpvy69wyhqmbac-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/lwmg4isvqp696jm54axqdgv5s87nd6gp-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/nhwqhlkmsxmc6incn6p6gpmrc9rpmrin-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/wxdqr9k1f1a5kkgbjnrn9af5b20fziq3-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/0klxzf67dqb0a6c65b2wp39zr4v4qa69-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/nkcsdbjp6pxw46zmyqcfbd6xki64skmf-gdb-8.1.1.drv': 13 dependencies couldn't be built
error: build of '/nix/store/nkcsdbjp6pxw46zmyqcfbd6xki64skmf-gdb-8.1.1.drv' failed
```
