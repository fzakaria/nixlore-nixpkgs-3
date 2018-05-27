From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add dependencies of repology
Date: Sun, 27 May 2018 17:24:24 +0000
Message-ID: <41118.c392349070@nixpkgs.nixlore.dev>
In-Reply-To: <41118@nixpkgs.nixlore.dev>
References: <41118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41118#issuecomment-392349070
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41118&attempt_id=120d7ec8-82b6-46ce-bd40-540b9f7ea136)

Attempted: libversion

Partial log (click to expand)
```
cannot build derivation '/nix/store/9zf8vyxi3f3v879lrkhvakgn526pvm7g-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0jy30mn99178zgn2plcnjwwpjm72avqg-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ii08999nrd2ygc1ac996xyxvch9pfqpc-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/45ggv278pcrykd3x6vyipp1p9xsdyghz-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cx21rfvj3ps2w3qlf4cqmb5f0k34flx3-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bvcvfz26zy22263av4fr3c79c0rxvwfa-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/8a1b2nd1w7mcccyac50n6pm2qs6spy20-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/bzhwnxdf134ddda7zbff908k3xjl4msw-cmake-3.11.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/yaab94zai5al3wna9jxavvsgkvd2rfhv-libversion-2.6.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/yaab94zai5al3wna9jxavvsgkvd2rfhv-libversion-2.6.0.drv' failed
```
