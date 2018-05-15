From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix build and setup hook
Date: Tue, 15 May 2018 22:10:26 +0000
Message-ID: <40566.c389329600@nixpkgs.nixlore.dev>
In-Reply-To: <40566@nixpkgs.nixlore.dev>
References: <40566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40566#issuecomment-389329600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40566&attempt_id=a7444600-716a-4014-8837-b6abc0f555cf)

Attempted: cmake

Partial log (click to expand)
```
cannot build derivation '/nix/store/4z5qw8dz05i9hj833gcklp0mvb214pzk-apple-framework-ServiceManagement.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/xi53swyhm6piliz5zvcrlkymzjq1j4rg-apple-framework-SystemConfiguration.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/0yqbn4hfws3dpm178zlxq84kvr2mfyhg-apple-framework-CoreGraphics.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/wv33vaq2wb7y53x5nm01am6463igcnh3-apple-framework-CoreServices.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/8lmza26rr90knxn1xwd0k29bd5im4vqh-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gsrgdk9nq1qmq4dga7fgwwkpwn21131m-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/pjn80v3fvyplsw3g24yin82m6m9chy5q-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/04avdz183avhgg2awh54slcr7b8zsajw-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/4v5whqyi0pygwanv0v160smf832zdv5d-cmake-3.10.2.drv': 14 dependencies couldn't be built
error: build of '/nix/store/4v5whqyi0pygwanv0v160smf832zdv5d-cmake-3.10.2.drv' failed
```
