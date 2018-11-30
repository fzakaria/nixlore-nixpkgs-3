From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Fri, 30 Nov 2018 04:07:08 +0000
Message-ID: <47678.c443084260@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-443084260
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47678&attempt_id=cec2abc0-f557-4a4d-bb2a-933ce6559b1d)

Attempted: darwin.dtrace, darwin.libpthread, xcbuild

Partial log (click to expand)
```
cannot build derivation '/nix/store/9sx9w4nq2k5pz7pibw36i5lpc3zb6fbk-apple-framework-ServiceManagement.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jfd60wy579m00xk4vg3pq8q4zkgmlwkr-apple-framework-SystemConfiguration.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/i1j139l79wv2jg0s9aq108l4j5kij4dy-apple-framework-CoreGraphics.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mr7yjc81fsnk5vpcj892105aankzcd7c-apple-framework-CoreServices.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4bf2bxbangmms49hjncyknrmbmd29i7g-apple-framework-ImageIO.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6gkmxvl6dpac5fp6bf8gwlnvs6qhysch-xcbuild-0.1.2-pre.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/7d2cdaz560zm3aynvkykbg7yn3v8yngz-xcodebuild-0.1.2-pre.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/z5c2px4a28kwlfq772vkqjc7qqb9nirs-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lmdv6vsbqfcixlwh7v8mfldkwg6z6319-dtrace-osx-10.12.6.drv': 11 dependencies couldn't be built
error: build of '/nix/store/7d2cdaz560zm3aynvkykbg7yn3v8yngz-xcodebuild-0.1.2-pre.drv', '/nix/store/90qarrc4jprs36znmh5qzy1369n1f4h0-libpthread-osx-10.12.6.drv', '/nix/store/lmdv6vsbqfcixlwh7v8mfldkwg6z6319-dtrace-osx-10.12.6.drv' failed
```
