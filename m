From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.20.2 -> 1.20.3
Date: Thu, 14 Jun 2018 13:52:45 +0000
Message-ID: <41999.c397303640@nixpkgs.nixlore.dev>
In-Reply-To: <41999@nixpkgs.nixlore.dev>
References: <41999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41999#issuecomment-397303640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41999&attempt_id=2adbf425-a640-44ae-b1cf-957822f45387)

Attempted: libuv

Partial log (click to expand)
```
cannot build derivation '/nix/store/si3n9icspl8ssfnrk8b3pik323fb2v23-apple-framework-Accelerate.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4p84qn4bjqd3waa46wmij1rwc3nsif39-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nqw7p10cgjcs1n1lsxa28rx0kls37g34-apple-framework-SystemConfiguration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/di88ci2x199zg68bzldcfk6j490j5hxs-apple-framework-CoreGraphics.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/p7q6z833pcly3cg67cv4d4d4cmvc80s4-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4h63gfqm24lappd6rfphcyk7cl3l1dpx-apple-framework-CoreText.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jc11svy34waban60xqyi92d82g1wpy6z-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gfh7mh9jl0n3gm77z8fffc03402ak4j9-apple-framework-ApplicationServices.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/skvb55lrr0dp2q3b4k93aabj058h3g5s-libuv-1.20.3.drv': 7 dependencies couldn't be built
error: build of '/nix/store/skvb55lrr0dp2q3b4k93aabj058h3g5s-libuv-1.20.3.drv' failed
```
