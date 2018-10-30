From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] particl-qt: init at 0.18.1.4
Date: Tue, 30 Oct 2018 10:13:57 +0000
Message-ID: <46760.c434243566@nixpkgs.nixlore.dev>
In-Reply-To: <46760@nixpkgs.nixlore.dev>
References: <46760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46760#issuecomment-434243566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46760&attempt_id=9d0634f0-8fcf-4edf-a671-1ee1dcb6126a)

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
builder for '/nix/store/ksfmc50pjr72cvaai0yq3903qc8sbys5-particl-qt-0.17.0.2.drv' failed with exit code 2
error: build of '/nix/store/ksfmc50pjr72cvaai0yq3903qc8sbys5-particl-qt-0.17.0.2.drv' failed
```
