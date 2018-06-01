From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: 1.4.40 -> 1.4.50
Date: Fri, 01 Jun 2018 21:09:22 +0000
Message-ID: <40694.c394009776@nixpkgs.nixlore.dev>
In-Reply-To: <40694@nixpkgs.nixlore.dev>
References: <40694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40694#issuecomment-394009776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40694&attempt_id=af44f9b1-b8ab-491c-8744-1a3ca40b3ad4)

Attempted: aws-sdk-cpp

Partial log (click to expand)
```
cannot build derivation '/nix/store/lrfp7l3059x5mk8kxly8z0fsza5s3c7m-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/b86djm5kla424h31pz4d7fs3wg9y8a9c-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7vamijvmpjjs5nznm5l2arfkfc54rps4-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1a104dgscqjg6q571z8f5gp6s2cc12pp-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/v3viqmsnp9hliwkayzwkrv0cfz501zba-cmake-3.11.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/g82g9cvgm7cir1f2dg3v5mvhzbjd8r3w-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/cvw1hlhgmxvhlscnjr2xhy086i3g19i9-apple-framework-AudioUnit.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/q7hs36lk18d2kzdm8yi9q9pf52hvfhcs-apple-framework-AudioToolbox.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/5jag6qbqijr11xzhfpbhahqp2h5s13qs-aws-sdk-cpp-1.4.50.drv': 9 dependencies couldn't be built
error: build of '/nix/store/5jag6qbqijr11xzhfpbhahqp2h5s13qs-aws-sdk-cpp-1.4.50.drv' failed
```
