From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.0 -> 3.2.1
Date: Thu, 28 Jun 2018 09:48:09 +0000
Message-ID: <42718.c400978841@nixpkgs.nixlore.dev>
In-Reply-To: <42718@nixpkgs.nixlore.dev>
References: <42718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42718#issuecomment-400978841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42718&attempt_id=f5a1dc79-f167-4a33-b6cf-d27b34a7f5d4)

Attempted: calamares

Partial log (click to expand)
```
[6876/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/bytebuffer.o
[6877/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/bufferqueue.o
[6878/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/copyonwritebuffer.o
[6879/16620] CXX obj/third_party/webrtc/pc/rtc_pc_base/mediamonitor.o
[6880/16620] CXX obj/third_party/webrtc/pc/peerconnection/rtpreceiver.o
[6881/16620] CXX obj/third_party/webrtc/modules/video_processing/video_processing/skin_detection.o
[6882/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/video_sender.o
building of '/nix/store/dpmlnvn2i8w2mw96can6k08pdbp4444c-qtwebengine-5.11.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5bgj2y6ywkr13k7xkylmvngxrklnkvis-calamares-3.2.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5bgj2y6ywkr13k7xkylmvngxrklnkvis-calamares-3.2.1.drv' failed
```
