From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radare2-cutter: 1.5 -> 1.6
Date: Sun, 15 Jul 2018 05:44:28 +0000
Message-ID: <43554.c405068982@nixpkgs.nixlore.dev>
In-Reply-To: <43554@nixpkgs.nixlore.dev>
References: <43554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43554#issuecomment-405068982
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43554&attempt_id=195c70bf-ac05-4654-b545-44985f98976c)

Attempted: radare2-cutter

Partial log (click to expand)
```
[6909/16620] CXX obj/third_party/webrtc/modules/video_coding/webrtc_stereo/stereo_decoder_adapter.o
[6910/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding_utility/vp8_header_parser.o
[6911/16620] CXX obj/third_party/webrtc/p2p/libstunprober/stunprober.o
[6912/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/transportdescriptionfactory.o
[6913/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/packettransportinternal.o
[6914/16620] AR obj/components/tracing/libtracing.a
[6915/16620] CXX obj/third_party/webrtc/p2p/rtc_p2p/stun.o
building of '/nix/store/9xhc0p79i75c1qbaf4mi9wz78b3x209c-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/9ikskb7np5x9670pwgip1kar2j6sjm7c-radare2-cutter-1.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9ikskb7np5x9670pwgip1kar2j6sjm7c-radare2-cutter-1.6.drv' failed
```
