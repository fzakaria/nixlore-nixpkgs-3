From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.1.6 -> 6.1.7
Date: Sun, 01 Apr 2018 06:36:45 +0000
Message-ID: <38282.c377766409@nixpkgs.nixlore.dev>
In-Reply-To: <38282@nixpkgs.nixlore.dev>
References: <38282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38282#issuecomment-377766409
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38282&attempt_id=f00cefc6-3daa-4b5e-a3de-9b96d4980c43)

Attempted: seafile-client

Partial log (click to expand)
```
[4895/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_denoiser_neon.o
[4896/17378] CXX obj/device/usb/public/interfaces/interfaces_blink/chooser_service.mojom-blink.o
[4897/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_decodemv.o
[4898/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_alt_ref_aq.o
[4899/17378] CXX obj/device/usb/public/interfaces/interfaces_blink/device_manager.mojom-blink.o
[4900/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_context_tree.o
[4901/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_aq_360.o
building of '/nix/store/fjdpckq6vi0va8yi2j82nrbrza01mm2a-qtwebengine-5.10.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/69p39dvx6ryanbdh7jachn4smygcbarp-seafile-client-6.1.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/69p39dvx6ryanbdh7jachn4smygcbarp-seafile-client-6.1.7.drv' failed
```
