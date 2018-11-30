From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Fri, 30 Nov 2018 03:34:56 +0000
Message-ID: <47678.c443079739@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443079739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=fe514a33-6e1d-45bc-82db-b4fb2b5d6a77)

Attempted: xcbuild

Partial log (click to expand)
```
cannot build derivation '/nix/store/8v4hbx47269sw9i5fda035xjwcjal5r6-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kx60p2f7dnpgsrbyz28nl71mpy0fp133-apple-framework-Accelerate.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9sx9w4nq2k5pz7pibw36i5lpc3zb6fbk-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jfd60wy579m00xk4vg3pq8q4zkgmlwkr-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/i1j139l79wv2jg0s9aq108l4j5kij4dy-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/mr7yjc81fsnk5vpcj892105aankzcd7c-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/4bf2bxbangmms49hjncyknrmbmd29i7g-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/c549wg4pmkxj42qzgf0i15cqspma4qqn-xcbuild-0.1.2-pre.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/7wlv3pq4hdi5whi439zh30vyzpip3bk4-xcodebuild-0.1.2-pre.drv': 9 dependencies couldn't be built
error: build of '/nix/store/7wlv3pq4hdi5whi439zh30vyzpip3bk4-xcodebuild-0.1.2-pre.drv' failed
```
