From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cairo: 1.15.14 -> 1.16.0
Date: Sun, 28 Oct 2018 00:41:10 +0000
Message-ID: <48734.c433666826@nixpkgs.nixlore.dev>
In-Reply-To: <48734@nixpkgs.nixlore.dev>
References: <48734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48734#issuecomment-433666826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48734&attempt_id=8d4a5811-974d-4791-a75d-98179e0c7d17)

Attempted: cairo

Partial log (click to expand)
```
cannot build derivation '/nix/store/j40hyf1jam1kdshq1mhsdpg1qfnjch0n-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/qnmq91k5kfrddhi65c1v1dp2al021bhl-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/br8g0nl315hkb3sqvb4j6764y30a32hc-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bnnl4xwyz5ga2klppj9cbmma7la2qw1q-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/c0rs7l5js19y52m9f27yj6kmd100p8jn-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/zhmb9hyiy0jbavbm3vv08xn78yyn091s-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/08bhzyl44qdrmf7j3c3q1w9wzb73k6lz-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/y6zmwb20gvj30snzcwfz3rbsb4ms06dc-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/rqcall9i7gkc1x941m6kd279d6z9a0kh-cairo-1.16.0.drv': 21 dependencies couldn't be built
error: build of '/nix/store/rqcall9i7gkc1x941m6kd279d6z9a0kh-cairo-1.16.0.drv' failed
```
