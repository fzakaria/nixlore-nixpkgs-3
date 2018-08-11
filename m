From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urh: 2.2.2 -> 2.2.3
Date: Sat, 11 Aug 2018 04:06:12 +0000
Message-ID: <44669.c412249084@nixpkgs.nixlore.dev>
In-Reply-To: <44669@nixpkgs.nixlore.dev>
References: <44669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44669#issuecomment-412249084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44669&attempt_id=9e633a79-0f16-4636-a782-5ca1a325f65f)

Attempted: urh

Partial log (click to expand)
```
[6845/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/video_receiver.o
[6846/16620] CXX obj/third_party/webrtc/modules/video_coding/webrtc_vp8/screenshare_layers.o
[6847/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/p2pconstants.o
[6848/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/video_coding_impl.o
[6849/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/receiver.o
building of '/nix/store/jwfni68ybhmxnibn47mlz0d3dplr6ipi-qtwebengine-5.11.1.drv' timed out after 3600 seconds
building of '/nix/store/4q4bj90g6w9ri9vb3hsabcksizym5msj-qtwebkit-5.212-alpha-01-26-2018.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5g5q4qs16kdci3g664ymznhl9yh762xb-python3.6-PyQt-5.10.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0a5ajnjxxzras7ws7jm365qg1qa979g9-urh-2.2.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0a5ajnjxxzras7ws7jm365qg1qa979g9-urh-2.2.3.drv' failed
```
