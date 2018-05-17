From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.2.6 -> 2.3
Date: Thu, 17 May 2018 10:09:07 +0000
Message-ID: <40629.c389816197@nixpkgs.nixlore.dev>
In-Reply-To: <40629@nixpkgs.nixlore.dev>
References: <40629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40629#issuecomment-389816197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40629&attempt_id=a1469e07-80ae-43e3-b2d0-8253690c55de)

Attempted: xpra

Partial log (click to expand)
```
shrinking /nix/store/19bd3pdqxk9m1xp2iwrgnhzrgzc14gah-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstapetag.so
shrinking /nix/store/19bd3pdqxk9m1xp2iwrgnhzrgzc14gah-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstalphacolor.so
shrinking /nix/store/19bd3pdqxk9m1xp2iwrgnhzrgzc14gah-gst-plugins-good-1.14.0/lib/gstreamer-1.0/libgstalpha.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/19bd3pdqxk9m1xp2iwrgnhzrgzc14gah-gst-plugins-good-1.14.0/lib
patching script interpreter paths in /nix/store/19bd3pdqxk9m1xp2iwrgnhzrgzc14gah-gst-plugins-good-1.14.0
checking for references to /build in /nix/store/19bd3pdqxk9m1xp2iwrgnhzrgzc14gah-gst-plugins-good-1.14.0...
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
cannot build derivation '/nix/store/aj110nhvi08yfb0kdhrfhc183bvqsxzv-xpra-2.3.drv': 6 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/aj110nhvi08yfb0kdhrfhc183bvqsxzv-xpra-2.3.drv' failed
```
