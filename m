From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radare2: 2.6.0 -> 2.7.0; radare2-cutter: 1.4 -> 1.5
Date: Wed, 11 Jul 2018 01:09:07 +0000
Message-ID: <43309.c404012805@nixpkgs.nixlore.dev>
In-Reply-To: <43309@nixpkgs.nixlore.dev>
References: <43309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43309#issuecomment-404012805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43309&attempt_id=fcffa146-6cfd-42c8-ae1f-42522f93ecfa)

Attempted: cutter, radare2, radare2-cutter

Partial log (click to expand)
```
[6778/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/transport_feedback.o
[6779/16620] CXX obj/third_party/webrtc/modules/video_capture/video_capture/device_info_external.o
[6780/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/rtp_packet_received.o
[6781/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/rtp_header_extension_map.o
[6782/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp/rtp_payload_registry.o
[6783/16620] CXX obj/third_party/protobuf/protobuf_lite/arenastring.o
[6784/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/rtt_filter.o
building of '/nix/store/dym26zy8a8nmzm168lqp4srak9rdd5i2-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/f3b51wg4fyp90ba58s9jdpax5vq2fn26-radare2-cutter-1.5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f3b51wg4fyp90ba58s9jdpax5vq2fn26-radare2-cutter-1.5.drv' failed
```
