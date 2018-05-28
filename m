From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add video recording to NixOS VM tests
Date: Mon, 28 May 2018 07:34:26 +0000
Message-ID: <41165.c392444936@nixpkgs.nixlore.dev>
In-Reply-To: <41165@nixpkgs.nixlore.dev>
References: <41165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41165#issuecomment-392444936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41165&attempt_id=5d0b230d-f3a6-471e-b481-c61eb2ff963f)

Attempted: qemu_test

Partial log (click to expand)
```
cannot build derivation '/nix/store/wn4vwaa25msqww4l6slh96v7rnhvc2qr-graphite2-1.3.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7zswqah6rx30dkcm6rvryzkj02hx39wh-snappy-1.1.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nk9fhqi8gpdj4k3sshzhmax5k860y83i-soxr-0.1.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hkihdgf951715cdmk7p33i4jx9aw4rkz-x265-2.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gmd19xlkyqm5y3j5lxa30gk8bizqgn16-harfbuzz-1.7.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4v0qxcxrh2ridnaljpijx5v0nzpxfd1y-libass-0.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j8845bkb9lwycvvdxqm2xyvx70nc8lcw-ffmpeg-3.4.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/y44na8h4sq0nynxz52aynsk2sh88z1nz-nixos-test-encode-video.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q1c9kkry2cx33sw0jh762fvqjdq9n5an-qemu-for-nixos-tests-2.12.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/q1c9kkry2cx33sw0jh762fvqjdq9n5an-qemu-for-nixos-tests-2.12.0.drv' failed
```
