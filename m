From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages set: last major updates before branch off
Date: Mon, 13 Aug 2018 13:16:32 +0000
Message-ID: <44973.c412514154@nixpkgs.nixlore.dev>
In-Reply-To: <44973@nixpkgs.nixlore.dev>
References: <44973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44973#issuecomment-412514154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44973&attempt_id=7a3a619d-a69e-4d83-9810-fbad312c995a)

Attempted: python, xcbuild

Partial log (click to expand)
```
cannot build derivation '/nix/store/q6j5a82ydpmflmnxx93mc16nwhvdlwfn-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/m0h2sryxzpw377667bmzp29jqz1qn5x1-apple-framework-Accelerate.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/sgqhdxlnw6as326nk51gqr7pkfkyf62z-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/82w97m6mwy5daxnlfg4b5gnvr92sxh9j-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/8qzmar61mczv5ypiqh6da1rqpb4mh5qv-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/pyyw2p9vm82qxkp22jdlzlpm25lj6cx6-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/xvv4r76kwvfv6gh1dcni9rdsjg36zy18-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0qr2p7lsywy6ip3pi4f8h94d28rrphb5-xcbuild-0.1.2-pre.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/1n0yavwbiy7wnsjhk81ix0z01ciaipp9-xcodebuild-0.1.2-pre.drv': 9 dependencies couldn't be built
error: build of '/nix/store/1n0yavwbiy7wnsjhk81ix0z01ciaipp9-xcodebuild-0.1.2-pre.drv', '/nix/store/sdn7dmm40s07sblqx9rxp2y5aj38i45a-python-2.7.15.drv' failed
```
