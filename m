From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:36:34 +0000
Message-ID: <47023.c423288776@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423288776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=5edb1a14-c40e-487d-ba59-1f8c4f1706e0)

Attempted: pkgsCross.raspberryPi.nethack, pkgsCross.aarch64-multiplatform.nethack

Partial log (click to expand)
```
shrinking /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/libexec/nethack/makedefs
shrinking /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/lib/nethackdir/recover
shrinking /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/lib/nethackdir/nethack
armv6l-unknown-linux-gnueabihf-strip is /nix/store/wxkx33zsws3ahjiqb91qasnpdbr8fc7b-armv6l-unknown-linux-gnueabihf-binutils-2.30/bin/armv6l-unknown-linux-gnueabihf-strip
stripping (with command armv6l-unknown-linux-gnueabihf-strip and flags -S) in /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/libexec  /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/bin
patching script interpreter paths in /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf
/nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf...
/nix/store/d1w4v6gfv6lpfzsy5m1nkv4xf7ick0vh-nethack-3.6.1-armv6l-unknown-linux-gnueabihf
/nix/store/cj87n10kd2cpd8cl5dc7k8jiyqf96wm1-nethack-3.6.1
```
