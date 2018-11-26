From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 13:58:49 +0000
Message-ID: <51027.c441647746@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#issuecomment-441647746
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51027&attempt_id=8e83878a-c566-436a-8218-eadc6c44b97a)

Attempted: pythonPackages.opencv4

Partial log (click to expand)
```
cannot build derivation '/nix/store/r2dmvln4h2ci08r3ij00ph5q8asg2b9k-apple-framework-QuickTime.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/m508f73y9wnf4dnq67br7gl6lvrr0nl1-apple-framework-AppKit.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/lkgrp94wwk73v8qs9v79iywzg2s1xm9q-apple-framework-CoreMedia.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/qf06qks45y4q6h6bdrbcpvs9x4jzkgkv-apple-framework-Cocoa.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/s5gcykf60nagka4q38jkxsv337mf1bdd-apple-framework-CoreMediaIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/59spkff5a393qymsy0axirc5g2nklabm-apple-framework-MediaToolbox.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/dwsr3y8ij1blphzr9nl4vr1hf0nc8dsx-apple-framework-VideoToolbox.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pwhs0hj9scn55y7gkcmdxm0irwvdcgd8-apple-framework-QTKit.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/d1rhs7msprbxinsia5pcwg522bxpbsij-opencv-4.0.0.drv': 22 dependencies couldn't be built
error: build of '/nix/store/d1rhs7msprbxinsia5pcwg522bxpbsij-opencv-4.0.0.drv' failed
```
