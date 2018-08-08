From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webrtc-audio-processing: 0.3 -> 0.3.1
Date: Wed, 08 Aug 2018 07:59:38 +0000
Message-ID: <44680.c411321408@nixpkgs.nixlore.dev>
In-Reply-To: <44680@nixpkgs.nixlore.dev>
References: <44680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44680#issuecomment-411321408
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44680&attempt_id=44e9aa88-af41-4a76-8b28-d8c9427313b3)

Attempted: webrtc-audio-processing

Partial log (click to expand)
```
#include <ApplicationServices/ApplicationServices.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:629: source/libsystem_wrappers_la-event.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-webrtc-audio-processing-0.3.1.drv-0/webrtc-audio-processing-0.3.1/webrtc/system_wrappers'
make[1]: *** [Makefile:460: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-webrtc-audio-processing-0.3.1.drv-0/webrtc-audio-processing-0.3.1/webrtc'
make: *** [Makefile:493: all-recursive] Error 1
builder for '/nix/store/i7pbhjn04vas6h8mfjjn49p25y6w0g1z-webrtc-audio-processing-0.3.1.drv' failed with exit code 2
error: build of '/nix/store/i7pbhjn04vas6h8mfjjn49p25y6w0g1z-webrtc-audio-processing-0.3.1.drv' failed
```
