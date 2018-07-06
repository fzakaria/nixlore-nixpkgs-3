From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] seafile-client: 6.1.8 -> 6.2.1
Date: Fri, 06 Jul 2018 10:10:49 +0000
Message-ID: <43106.c402991455@nixpkgs.nixlore.dev>
In-Reply-To: <43106@nixpkgs.nixlore.dev>
References: <43106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43106#issuecomment-402991455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43106&attempt_id=09d1cb27-13d0-45a0-b69f-e1926d1f85a6)

Attempted: libsearpc, seafile-client, seafile-shared

Partial log (click to expand)
```
[6879/16620] STAMP obj/third_party/webrtc/pc/rtc_pc_base.inputdeps.stamp
[6880/16620] CXX obj/third_party/webrtc/modules/video_coding/webrtc_vp9/vp9_impl.o
[6881/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp/packet_loss_stats.o
[6882/16620] CXX obj/third_party/webrtc/modules/desktop_capture/desktop_capture_generic/desktop_frame_rotation.o
[6883/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/packetsocketfactory.o
[6884/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/remb.o
[6885/16620] CXX obj/third_party/webrtc/modules/video_capture/video_capture_module/video_capture_factory.o
building of '/nix/store/iixzzbhh3arr5kjf3x6ndsfbgwv107qf-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/99y98ay739pnl8yf9hy1is9p11hlbxjb-seafile-client-6.2.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/99y98ay739pnl8yf9hy1is9p11hlbxjb-seafile-client-6.2.1.drv', '/nix/store/jpf85i09yjxi6cl7kg84fmcd9b8vyrp9-seafile-shared-6.2.1.drv' failed
```
