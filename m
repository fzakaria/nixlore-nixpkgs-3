From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.0.4 -> 2.1.0
Date: Tue, 05 Jun 2018 22:47:52 +0000
Message-ID: <41500.c394884646@nixpkgs.nixlore.dev>
In-Reply-To: <41500@nixpkgs.nixlore.dev>
References: <41500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41500#issuecomment-394884646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41500&attempt_id=3007822c-205f-4970-9b90-2513f2d7a0fd)

Attempted: urh

Partial log (click to expand)
```
[5050/17529] CC obj/third_party/libvpx/bundled_libvpx/vpx_convolve8_neon.o
[5051/17529] CC obj/third_party/libvpx/bundled_libvpx/vp9_tokenize.o
[5052/17529] CC obj/third_party/libvpx/bundled_libvpx/vpx_convolve.o
[5053/17529] CC obj/third_party/libvpx/bundled_libvpx/vp9_decodemv.o
[5054/17529] CC obj/third_party/libvpx/bundled_libvpx/sum_squares.o
[5055/17529] CXX obj/third_party/icu/bundled_icuuc/rbbinode.o
building of '/nix/store/8k9240d1cfnv670s79d2c7n9vc2bs26h-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/sxr2a9lr5xf5wwk4visyfhcsahpgz9p4-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nn5xg730486ba4l65g1hr5iwnfkvdimz-urh-2.1.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/nn5xg730486ba4l65g1hr5iwnfkvdimz-urh-2.1.0.drv' failed
```
