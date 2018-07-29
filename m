From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Firefox on Darwin
Date: Sun, 29 Jul 2018 06:57:30 +0000
Message-ID: <44186.c408656514@nixpkgs.nixlore.dev>
In-Reply-To: <44186@nixpkgs.nixlore.dev>
References: <44186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44186#issuecomment-408656514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44186&attempt_id=6f3ea676-2b4b-4fb0-bb22-405316207b08)

Attempted: darwin.objc4, libuv, xcbuild

Partial log (click to expand)
```
cannot build derivation '/nix/store/di4yx5m758307v95ridys2qc52f6m9fd-apple-framework-Security.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/7j5v6ynzzsx81wqx3m6m8jzycfsp75w1-apple-framework-Accelerate.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/68svpqx85ln40vai960c3qv8kf981jc7-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/p6798cmj6il0dchpx7gb9g97as6gjxpr-apple-framework-SystemConfiguration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1nbwvn89lwlgmqk9bh6p6184n01rh7w2-apple-framework-CoreGraphics.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/dcp8s0plbr7kiksd5kqwga5srfdyiap5-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/yngxibi166ildbw3xwvxw8axzcwk56v9-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/prfxmw0gayijq9mis0i40rjnpqyjysdf-xcbuild-0.1.2-pre.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/v4nvqrjcs3pm8vikf8p9ja4swr75y54a-xcodebuild-0.1.2-pre.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/m58483bhf3cis5mmpbqxvv85z3l07ajh-objc4-osx-10.11.6.drv', '/nix/store/shwgifkax6pgj8ys0dbz24cy4c3rnxnf-libuv-1.21.0.drv', '/nix/store/v4nvqrjcs3pm8vikf8p9ja4swr75y54a-xcodebuild-0.1.2-pre.drv' failed
```
