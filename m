From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: remove darwin-specific derivations
Date: Sat, 08 Sep 2018 07:36:28 +0000
Message-ID: <45635.c419620526@nixpkgs.nixlore.dev>
In-Reply-To: <45635@nixpkgs.nixlore.dev>
References: <45635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45635#issuecomment-419620526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45635&attempt_id=78d991b1-14a0-44ab-96bb-7532eb03b6eb)

Attempted: mesa

Partial log (click to expand)
```
cannot build derivation '/nix/store/5p919faiwldcqs9ka8clwrpd1qqdm4gi-python2.7-pathlib2-2.3.2.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/i28afda96nihh9jxq5djqkx85y58a9wr-apple-framework-CoreVideo.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/rpn119w6v8b2676rwrjnrfnagdynpqba-apple-framework-Foundation.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/yrb8d0lq0irc5gix4rd3d6i1j43dcqdi-python2.7-pytest-3.7.4.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/yz9n8x1cci28r46wbwkynvwp5rjxavp7-apple-framework-QuartzCore.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/7z25jqcsq8rq3ppvhagk2dfh7hyh85ny-python2.7-Mako-1.0.7.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/sz6qzh5fyvkvgfzqvymj46zr00kpmfps-apple-framework-Carbon.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/rd8c55w7gxx439csvjn3j3cm4zlh195p-apple-lib-Xplugin.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/m4676l5ayahpqgzr8yffngv9an3n92p9-mesa-noglu-18.1.7.drv': 30 dependencies couldn't be built
error: build of '/nix/store/m4676l5ayahpqgzr8yffngv9an3n92p9-mesa-noglu-18.1.7.drv' failed
```
