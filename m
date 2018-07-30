From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Mon, 30 Jul 2018 02:32:56 +0000
Message-ID: <43390.c408730128@nixpkgs.nixlore.dev>
In-Reply-To: <43390@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#issuecomment-408730128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43390&attempt_id=59c3675b-435a-44c5-b4b9-d97e91640fe8)

Attempted: electron-cash

Partial log (click to expand)
```
[7008/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_generic/asyncpacketsocket.o
[7009/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/packetlossestimator.o
[7010/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp/ulpfec_receiver_impl.o
[7011/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_generic/asynctcpsocket.o
[7012/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp/forward_error_correction_internal.o
[7013/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_generic/messagedigest.o
building of '/nix/store/3kd7fwwh5jbqajjir6q7zc1ra1c03qvy-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/s97r7fq8p8in3blhz0vqi6iy8k7rgxkj-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j97i0vlyqy1hb40db7p2bwapmkmb7gll-electron-cash-3.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/j97i0vlyqy1hb40db7p2bwapmkmb7gll-electron-cash-3.3.drv' failed
```
