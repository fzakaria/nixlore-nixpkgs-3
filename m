From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 16:33:00 +0000
Message-ID: <50835.c440338223@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440338223
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=ee4c922f-3abf-45b1-b0cd-fcd8379ed169)

Attempted: pkgsCross.aarch64-multiplatform.blsd

Partial log (click to expand)
```
checking for references to /build in /nix/store/539hcp9hn0p883f35xl5mydvk98avkap-openssl-1.0.2p-aarch64-unknown-linux-gnu-debug...
output '/nix/store/j85g10n183rizagx0lchdwqqsbkkdlby-openssl-1.0.2p-aarch64-unknown-linux-gnu-bin' is not allowed to refer to the following paths:
      /nix/store/1dzsd6drn31dgp3hk74x2h87j6jdj55b-perl-5.28.0
cannot build derivation '/nix/store/jngy8yl6xlw11iv47shxp2d7dm2ac981-libkrb5-1.15.2-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/babkf3pdndyz12q1a972rsjvdkdpzpjb-libssh2-1.8.0-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a6wslj7v8al55zcpp62gpj5pn8yhfhzy-nghttp2-1.34.0-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9yhw4mkf7s10bcy5kzvrpaclvi9hjsnn-curl-7.62.0-aarch64-unknown-linux-gnu.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qc8zh4h655z8j3xf9vqfh8fbyacpa644-libgit2-0.27.7-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/9gb621fifg3kwv2qfdlky658h5wns2aq-blsd-2017-07-27-aarch64-unknown-linux-gnu.drv': 3 dependencies couldn't be built
error: build of '/nix/store/9gb621fifg3kwv2qfdlky658h5wns2aq-blsd-2017-07-27-aarch64-unknown-linux-gnu.drv' failed
```
