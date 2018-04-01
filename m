From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix monero-gui build
Date: Sun, 01 Apr 2018 10:11:32 +0000
Message-ID: <38218.c377776522@nixpkgs.nixlore.dev>
In-Reply-To: <38218@nixpkgs.nixlore.dev>
References: <38218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38218#issuecomment-377776522
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38218&attempt_id=47f6b52a-48ec-413a-87f8-0893e5fa4eab)

Attempted: monero, monero-gui

Partial log (click to expand)
```
[4878/17378] CC obj/third_party/libvpx/bundled_libvpx/segmentation.o
[4879/17378] CC obj/third_party/libvpx/bundled_libvpx/loopfilter_filters.o
[4880/17378] CXX obj/third_party/libjingle_xmpp/rtc_task_runner/taskparent.o
[4881/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_frame_buffers.o
[4882/17378] CC obj/third_party/libvpx/bundled_libvpx/vp9_dsubexp.o
[4883/17378] CXX obj/third_party/icu/bundled_icui18n/stsearch.o
building of '/nix/store/fjdpckq6vi0va8yi2j82nrbrza01mm2a-qtwebengine-5.10.1.drv' timed out after 3600 seconds
building of '/nix/store/s88w031vgnjgvkqg5vsxlhaqjr7xc2fw-monero-0.12.0.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wckl8q7z0ylpfj49znynjzqjpzl643fi-monero-gui-2018-03-31.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/s88w031vgnjgvkqg5vsxlhaqjr7xc2fw-monero-0.12.0.0.drv', '/nix/store/wckl8q7z0ylpfj49znynjzqjpzl643fi-monero-gui-2018-03-31.drv' failed
```
