From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.3 -> 1.5.4
Date: Sat, 07 Jul 2018 23:04:55 +0000
Message-ID: <43155.c403248527@nixpkgs.nixlore.dev>
In-Reply-To: <43155@nixpkgs.nixlore.dev>
References: <43155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43155#issuecomment-403248527
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43155&attempt_id=24303da2-060e-4cf7-ab4b-6a8cafeaf01a)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/lib  /nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/bin
patching script interpreter paths in /nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4
/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4...
wrapping `/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/bin/syncplay-server'...
wrapping `/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4/bin/syncplay'...
/nix/store/hchc528bi262w80bhg4b9yrv42ywqij0-syncplay-1.5.4
```
