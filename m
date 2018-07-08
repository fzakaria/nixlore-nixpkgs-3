From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsyncthingtray: fix compile with Qt 5.11
Date: Sun, 08 Jul 2018 01:22:52 +0000
Message-ID: <43158.c403254386@nixpkgs.nixlore.dev>
In-Reply-To: <43158@nixpkgs.nixlore.dev>
References: <43158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43158#issuecomment-403254386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43158&attempt_id=f8b8efbc-552c-429d-b452-d6a45cdf32e3)

Attempted: qsyncthingtray

Partial log (click to expand)
```
[6918/16620] CXX obj/third_party/webrtc/pc/peerconnection/mediastream.o
[6919/16620] CXX obj/third_party/webrtc/modules/audio_coding/neteq/packet_buffer.o
[6920/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/stunport.o
[6921/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/transportdescriptionfactory.o
[6922/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/report_block.o
[6923/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/udptransport.o
[6924/16620] CXX obj/third_party/webrtc/pc/peerconnection/videotrack.o
building of '/nix/store/n7rqbpjnb85rl07h8r2ra2qz3906kxj5-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/zg17kdqdnlf2xy5gkbqvr2gs1cdr0s7z-qsyncthingtray-0.5.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zg17kdqdnlf2xy5gkbqvr2gs1cdr0s7z-qsyncthingtray-0.5.8.drv' failed
```
