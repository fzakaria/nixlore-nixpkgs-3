From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.5 -> 1.6.0
Date: Sun, 11 Nov 2018 01:05:08 +0000
Message-ID: <50213.c437634853@nixpkgs.nixlore.dev>
In-Reply-To: <50213@nixpkgs.nixlore.dev>
References: <50213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50213#issuecomment-437634853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50213&attempt_id=32b192f4-89e8-447c-9ba0-5fa9b2d5fee2)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/lib  /nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/bin
patching script interpreter paths in /nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0
/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/bin/syncplay: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/bwfygfcdvis9wd1c1v51xwnwhw1hx0a0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0...
wrapping `/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/bin/syncplay-server'...
wrapping `/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0/bin/syncplay'...
/nix/store/9c0zpv22sv1f2vavhjkd0w3wvxbjpr9x-syncplay-1.6.0
```
