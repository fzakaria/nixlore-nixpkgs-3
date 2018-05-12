From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.plover.dev: 4.0.0.dev6 -> 4.0.0.dev8
Date: Sat, 12 May 2018 22:36:55 +0000
Message-ID: <40345.c388588147@nixpkgs.nixlore.dev>
In-Reply-To: <40345@nixpkgs.nixlore.dev>
References: <40345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40345#issuecomment-388588147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40345&attempt_id=37f367f1-6ab6-45fa-a22e-a541d55a5ac8)

Attempted: plover.dev

Partial log (click to expand)
```
[4961/17529] CC obj/third_party/libvpx/bundled_libvpx/vp8_skin_detection.o
[4962/17529] CXX obj/third_party/icu/bundled_icuuc/ubidi.o
[4963/17529] CC obj/third_party/libvpx/bundled_libvpx/dboolhuff.o
[4964/17529] CXX obj/third_party/icu/bundled_icuuc/propname.o
[4965/17529] CC obj/third_party/libvpx/bundled_libvpx/decodemv.o
[4966/17529] CC obj/third_party/libvpx/bundled_libvpx/denoising.o
building of '/nix/store/8nj7ymifklw7cdrjs99s93l4df59aihs-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/mbxr6gli572pdfkanj6rhlndvw0xh6wm-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dps50zbkh7nz4nkgwxs1k2983hpnn152-python3.6-plover-4.0.0.dev8.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/dps50zbkh7nz4nkgwxs1k2983hpnn152-python3.6-plover-4.0.0.dev8.drv' failed
```
