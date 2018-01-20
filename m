From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phantomjs2: set QT_QPA_PLATFORM to allow use in daemons
Date: Sat, 20 Jan 2018 16:17:15 +0000
Message-ID: <34069.r90307605@nixpkgs.nixlore.dev>
In-Reply-To: <34069@nixpkgs.nixlore.dev>
References: <34069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34069#pullrequestreview-90307605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
cannot build derivation '/nix/store/3bz85dj54hys06ls0fs97qkf834wydzy-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/skgxashafxad1cl9gfvqrbazv5m2k33b-qtsvg-5.10.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rxlvjn7fqh223264wwyirlpldygin11v-qtxmlpatterns-5.10.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/px4nnajjnmzhrzgihq2gxjklf7vfd6h0-qtdeclarative-5.10.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nnz50r45pcl2qkjwnln6mh2pwwh8f8zh-qtmultimedia-5.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5vzsv5dw9bvgcyysc3b3ckpl0w8asrwg-qtsensors-5.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/29iivkf5q5a0iivf6d969224bqgjf1q1-qtlocation-5.10.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8df9j7znk1dgzza1hpvh729rqkzbjx50-qtwebkit-5.9.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/d9j10a178v2xfz80s2qiwc3skr3d70j3-phantomjs-2.1.1.drv': 3 dependencies couldn't be built
error: build of '/nix/store/d9j10a178v2xfz80s2qiwc3skr3d70j3-phantomjs-2.1.1.drv' failed
```
