From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herwig: 7.1.1 -> 7.1.2
Date: Tue, 27 Feb 2018 04:49:07 +0000
Message-ID: <35704.c368746538@nixpkgs.nixlore.dev>
In-Reply-To: <35704@nixpkgs.nixlore.dev>
References: <35704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35704#issuecomment-368746538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35704&attempt_id=5617c21a-4047-4c98-9c94-5a4aa2f7af23)

Partial log (click to expand)
```
shrinking /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/lib/Herwig/HwBaryonDecay.so.9.0.0
shrinking /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/lib/Herwig/HwAnalysis.so.11.0.0
shrinking /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/lib/Herwig/HwPomeronFlux.so.4.0.0
shrinking /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/lib/Herwig/HwJetsAnalysis.so.4.0.0
shrinking /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/lib/Herwig/HwPowhegMEHadron.so.8.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/lib  /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/bin 
patching script interpreter paths in /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2
/nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2/bin/herwig-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-herwig-7.1.2.drv-0 in /nix/store/wl85ali5l9g4naazpbkdlk3aqrlwi2g4-herwig-7.1.2...
```
