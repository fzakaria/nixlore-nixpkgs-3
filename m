From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.3.1 -> 1.3.2
Date: Thu, 14 Jun 2018 06:52:24 +0000
Message-ID: <41965.c397190760@nixpkgs.nixlore.dev>
In-Reply-To: <41965@nixpkgs.nixlore.dev>
References: <41965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41965#issuecomment-397190760
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41965&attempt_id=6b4259c8-f27c-488d-bf54-fef3c7964fa3)

Attempted: qutebrowser

Partial log (click to expand)
```
[4875/17529] CC obj/third_party/libvpx/bundled_libvpx/alloccommon.o
[4876/17529] CC obj/third_party/libvpx/bundled_libvpx/swapyv12buffer.o
[4877/17529] CXX obj/third_party/icu/bundled_icuuc/uinit.o
[4878/17529] CXX obj/third_party/icu/bundled_icuuc/stringtriebuilder.o
[4879/17529] CC obj/third_party/libvpx/bundled_libvpx/reconinter.o
[4880/17529] CC obj/third_party/libvpx/bundled_libvpx/loopfiltersimplehorizontaledge_neon.o
building of '/nix/store/lssdkibmydaff326bfilmdkgzmhbdz7k-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/cdkfra7xdjkzw6gnvhyj8jbsxsv7m2ib-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6b9hqh8vqwfyznp8z0dxbclwak2hx56i-qutebrowser-1.3.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6b9hqh8vqwfyznp8z0dxbclwak2hx56i-qutebrowser-1.3.2.drv' failed
```
