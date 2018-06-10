From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cura: 3.2.1 -> 3.3.1
Date: Sun, 10 Jun 2018 10:59:56 +0000
Message-ID: <41623.c396039809@nixpkgs.nixlore.dev>
In-Reply-To: <41623@nixpkgs.nixlore.dev>
References: <41623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41623#issuecomment-396039809
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41623&attempt_id=4c1290a7-4eab-462c-883b-bad01ed0c9bf)

Attempted: cura, curaengine

The following builds were skipped because they don't evaluate on aarch64-linux: libarcus

Partial log (click to expand)
```
[5107/17529] CXX obj/third_party/libyuv/libyuv_internal/convert_to_i420.o
[5108/17529] CXX obj/third_party/libyuv/libyuv_internal/convert_from.o
[5109/17529] CXX obj/third_party/libyuv/libyuv_internal/convert_from_argb.o
cannot build derivation '/nix/store/cr8jk6b7psn4s8hq7xhb7sa1vnqg304x-python3.6-numpy-stl-2.4.1.drv': 1 dependencies couldn't be built
[5110/17529] CXX obj/third_party/libyuv/libyuv_internal/convert.o
building of '/nix/store/in3z0dbriysjc14xkf7yvlxvn80p9znw-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/39cgby6i7icfyybyxbalzi5d4h60gl5h-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q2pb7a6j2070dacfm51kxgl6gzynm33f-uranium-3.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zn9mc8pbwky1j6k651vni62n8rxaicgx-cura-3.3.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/zn9mc8pbwky1j6k651vni62n8rxaicgx-cura-3.3.1.drv' failed
```
