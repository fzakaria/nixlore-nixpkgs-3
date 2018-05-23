From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsynth: 0.5.0 -> 0.5.1
Date: Wed, 23 May 2018 03:39:37 +0000
Message-ID: <40954.c391210394@nixpkgs.nixlore.dev>
In-Reply-To: <40954@nixpkgs.nixlore.dev>
References: <40954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40954#issuecomment-391210394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40954&attempt_id=885c9684-3ecd-4936-87ba-eba5cb8ab9cd)

Attempted: qsynth

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/f42m0p5lv1vrkf919w20k84d30346zhh-libinput-1.10.0-dev/lib
patching script interpreter paths in /nix/store/f42m0p5lv1vrkf919w20k84d30346zhh-libinput-1.10.0-dev
checking for references to /build in /nix/store/f42m0p5lv1vrkf919w20k84d30346zhh-libinput-1.10.0-dev...
cannot build derivation '/nix/store/n3mh8vg5hp21xzpnfkc4dsvzzi8vxdig-qtbase-5.10.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/aabai925nf3iqxfv7n5vvccr9b1fyvq6-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2x9hgw8m1s9yk7wg9dnbhmdgikqml0lq-qttools-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bz6a134vvcn72rl7s4aj1xjwa82yvwn1-qtx11extras-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q4szm12mgm4fvwry6kr9hxd002iwn47j-qsynth-0.5.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/q4szm12mgm4fvwry6kr9hxd002iwn47j-qsynth-0.5.1.drv' failed
```
