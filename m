From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omniorb: 4.2.0 -> 4.2.2
Date: Wed, 28 Feb 2018 02:33:10 +0000
Message-ID: <35930.c369100566@nixpkgs.nixlore.dev>
In-Reply-To: <35930@nixpkgs.nixlore.dev>
References: <35930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35930#issuecomment-369100566
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35930&attempt_id=516938d6-f689-4621-bdbd-5acf11af5b99)

Partial log (click to expand)
```
shrinking /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/lib/libomniDynamic4.so.2.2
shrinking /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/lib/python2.7/site-packages/_omniidlmodule.so.4.2
shrinking /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/lib/libomnithread.so.4.0
shrinking /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/lib/libCOSDynamic4.so.2.2
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/lib  /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/bin 
patching script interpreter paths in /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2
/nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2/bin/omniidlrun.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/7b2z0vfbs9539ga4pxx5gmli47rz5y3n-python-2.7.14/bin/python"
checking for references to /tmp/nix-build-omniorb-4.2.2.drv-0 in /nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2...
/nix/store/h94k1a3vvna29as5663ch6vffml5p07w-omniorb-4.2.2
```
