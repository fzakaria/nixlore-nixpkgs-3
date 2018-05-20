From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleitk: 1.0.0 -> 1.1.0
Date: Sun, 20 May 2018 21:01:25 +0000
Message-ID: <40832.c390512409@nixpkgs.nixlore.dev>
In-Reply-To: <40832@nixpkgs.nixlore.dev>
References: <40832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40832#issuecomment-390512409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40832&attempt_id=f547469e-d5d3-4f28-ab05-e0d6664bd421)

Attempted: simpleitk

Partial log (click to expand)
```
shrinking /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0/lib/libSimpleITK_ITKAntiAlias-1.1.so.1
shrinking /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0/lib/libSimpleITK_ITKAnisotropicSmoothing-1.1.so.1
shrinking /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0/lib/libSimpleITKBasicFilters0-1.1.so.1
shrinking /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0/lib/libSimpleITKCommon-1.1.so.1
shrinking /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0/lib/libSimpleITKExplicit-1.1.so.1
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0/lib
patching script interpreter paths in /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0
checking for references to /build in /nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0...
/nix/store/k84jqvbafjg75171wzdw1mmqp1id7pry-simpleitk-1.1.0
```
