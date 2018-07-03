From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.3 -> 1.4.0
Date: Tue, 03 Jul 2018 16:26:10 +0000
Message-ID: <42916.c402215834@nixpkgs.nixlore.dev>
In-Reply-To: <42916@nixpkgs.nixlore.dev>
References: <42916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42916#issuecomment-402215834
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42916&attempt_id=5bb9682f-025b-4e89-97c3-9dcc99380ff0)

Attempted: qutebrowser

Partial log (click to expand)
```
[7208/16620] CXX obj/skia/skia/SkMD5.o
[7209/16620] CXX obj/skia/skia/SkEdge.o
[7210/16620] CXX obj/skia/skia/SkMaskCache.o
[7211/16620] CXX obj/skia/skia/SkMallocPixelRef.o
[7212/16620] CXX obj/skia/skia/SkMultiPictureDraw.o
[7213/16620] CXX obj/skia/skia/SkLiteDL.o
building of '/nix/store/wvq488xi3ynj2yvl9i7r37bp5nylgqg7-qtwebengine-5.11.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/hjl8p6bkwdc6cvzi0qpcjysygj0csagk-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/24v4a60h3cmi4x9q49018if0l6h7bhaw-qutebrowser-1.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/24v4a60h3cmi4x9q49018if0l6h7bhaw-qutebrowser-1.4.0.drv' failed
```
