From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jack1: 0.124.1 -> 0.125.0
Date: Sat, 17 Mar 2018 01:20:18 +0000
Message-ID: <37203.c373883225@nixpkgs.nixlore.dev>
In-Reply-To: <37203@nixpkgs.nixlore.dev>
References: <37203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37203#issuecomment-373883225
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37203&attempt_id=a66549b8-5cb7-4dcc-b98e-1b4817888bdc)

Attempted: jack1

Partial log (click to expand)
```
#include <CoreAudio/HostTime.h>
         ^~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:566: libjackcommon_la-client.lo] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-jack1-0.125.0.drv-0/jack-audio-connection-kit-0.125.0/libjack'
make[1]: *** [Makefile:537: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-jack1-0.125.0.drv-0/jack-audio-connection-kit-0.125.0'
make: *** [Makefile:422: all] Error 2
builder for '/nix/store/dr86ci57xhraix6k5pyn9l9s69nfa4np-jack1-0.125.0.drv' failed with exit code 2
error: build of '/nix/store/dr86ci57xhraix6k5pyn9l9s69nfa4np-jack1-0.125.0.drv' failed
```
