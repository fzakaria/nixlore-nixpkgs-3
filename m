From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshot-qt: 2.4.1 -> 2.4.2
Date: Wed, 04 Jul 2018 04:28:58 +0000
Message-ID: <42970.c402359708@nixpkgs.nixlore.dev>
In-Reply-To: <42970@nixpkgs.nixlore.dev>
References: <42970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42970#issuecomment-402359708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42970&attempt_id=84bdebfd-1027-4a17-8e1d-dfa783adecae)

Attempted: openshot-qt

Partial log (click to expand)
```
[6841/16620] CXX obj/third_party/webrtc/pc/peerconnection/rtpreceiver.o
[6842/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/flags.o
[6843/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/bytebuffer.o
[6844/16620] CXX obj/third_party/webrtc/pc/rtc_pc_base/srtptransport.o
[6845/16620] CXX obj/third_party/webrtc/modules/rtp_rtcp/rtp_rtcp_format/fir.o
[6846/16620] AR obj/third_party/pdfium/libfpdfapi.a
building of '/nix/store/5fjrmjmnaj6x0gavajnx2z7avhmhzy18-qtwebengine-5.11.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/f6lagk82p02dmcyzk2lan6yf713wp4lz-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y9fn0jc031iwagnkdgf3h854nd2g4k9v-openshot-qt-2.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/y9fn0jc031iwagnkdgf3h854nd2g4k9v-openshot-qt-2.4.2.drv' failed
```
