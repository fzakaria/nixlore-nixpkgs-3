From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix test timeout and downgraded R tests
Date: Wed, 28 Nov 2018 22:51:32 +0000
Message-ID: <51191.c442635953@nixpkgs.nixlore.dev>
In-Reply-To: <51191@nixpkgs.nixlore.dev>
References: <51191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51191#issuecomment-442635953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51191&attempt_id=a2c8e584-4664-4657-ba91-f8a0232ca96a)

Attempted: sage

Partial log (click to expand)
```
sage -t --long /nix/store/wl8xb3diwn6kvaqanb1dp6a2bav612ym-sage-src-8.4/src/sage/misc/six.py
    [26 tests, 0.01 s]
sage -t --long /nix/store/wl8xb3diwn6kvaqanb1dp6a2bav612ym-sage-src-8.4/src/sage/misc/sphinxify.py
    [9 tests, 1.29 s]
sage -t --long /nix/store/wl8xb3diwn6kvaqanb1dp6a2bav612ym-sage-src-8.4/src/sage/misc/stopgap.pyx
    [11 tests, 0.01 s]
sage -t --long /nix/store/wl8xb3diwn6kvaqanb1dp6a2bav612ym-sage-src-8.4/src/sage/misc/superseded.py
building of '/nix/store/ac6w9dnp2xg46jab6xl45f81f4ry1aiv-sage-tests-8.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ngcd06px6dh6dq6hwm5w63sbxva5rxs3-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ngcd06px6dh6dq6hwm5w63sbxva5rxs3-sage-8.4.drv' failed
```
