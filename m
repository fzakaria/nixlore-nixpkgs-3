From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Sat, 14 Jul 2018 08:08:43 +0000
Message-ID: <37316.c405007531@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-405007531
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=da7646ab-d0af-46d1-9284-655e73090b45)

Attempted: qutebrowser

Partial log (click to expand)
```
[6959/16620] CXX obj/third_party/webrtc/modules/video_coding/video_coding/packet.o
[6960/16620] CXX obj/third_party/pdfium/fpdfapi/fpdfapi_jumbo_16.o
[6961/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/pathutils.o
[6962/16620] AR obj/third_party/pdfium/libfpdfapi.a
[6963/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/histogram_percentile_counter.o
[6964/16620] CXX obj/third_party/webrtc/pc/rtc_pc_base/audiomonitor.o
building of '/nix/store/9xhc0p79i75c1qbaf4mi9wz78b3x209c-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/idylwdijvdbr7yda304j3qi8pvsaa6sb-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9g1zvyqqwvynzknnnbnd9x1l08ggc019-qutebrowser-1.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9g1zvyqqwvynzknnnbnd9x1l08ggc019-qutebrowser-1.4.1.drv' failed
```
