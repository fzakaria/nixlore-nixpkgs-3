From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Thu, 01 Nov 2018 19:52:08 +0000
Message-ID: <46760.c435164933@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-435164933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46760&attempt_id=4656d17c-4d01-461a-81ad-64273a0c7449)

Attempted: particl-qt

Partial log (click to expand)
```
 #include <usbdevice/trezor/messages.pb.h>
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:7801: usbdevice/libparticl_usbdevice_a-trezordevice.o] Error 1
make[2]: Leaving directory '/build/particl-core-0.17.0.2/src'
make[1]: *** [Makefile:11905: all-recursive] Error 1
make[1]: Leaving directory '/build/particl-core-0.17.0.2/src'
make: *** [Makefile:796: all-recursive] Error 1
builder for '/nix/store/davlh00g0pm00nb4zaf39njrv8cv2nmi-particl-qt-0.17.0.2.drv' failed with exit code 2
error: build of '/nix/store/davlh00g0pm00nb4zaf39njrv8cv2nmi-particl-qt-0.17.0.2.drv' failed
```
