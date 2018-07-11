From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.0 -> 1.4.1
Date: Wed, 11 Jul 2018 17:02:31 +0000
Message-ID: <43365.c404241732@nixpkgs.nixlore.dev>
In-Reply-To: <43365@nixpkgs.nixlore.dev>
References: <43365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43365#issuecomment-404241732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43365&attempt_id=cfa72366-6a6d-4710-b0dc-7717541a25e5)

Attempted: qutebrowser

Partial log (click to expand)
```
[6972/16620] STAMP obj/third_party/webrtc/rtc_base/sanitizer.stamp
[6973/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/string_to_number.o
[6974/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/timeutils.o
[6975/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/timestampaligner.o
[6976/16620] CXX obj/third_party/webrtc/pc/rtc_pc_base/mediasession.o
[6977/16620] CXX obj/third_party/webrtc/rtc_base/rtc_base_approved_generic/race_checker.o
building of '/nix/store/dym26zy8a8nmzm168lqp4srak9rdd5i2-qtwebengine-5.11.1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/nmdvrhpcimz3p0n98by374wn217mnkid-python3.6-PyQt-5.10.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a202hyf2z7vhw1fbi049a1z963afhwgc-qutebrowser-1.4.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/a202hyf2z7vhw1fbi049a1z963afhwgc-qutebrowser-1.4.1.drv' failed
```
