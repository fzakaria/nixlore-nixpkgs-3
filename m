From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.3 -> 1.5.5
Date: Mon, 09 Jul 2018 10:59:13 +0000
Message-ID: <43245.c403440908@nixpkgs.nixlore.dev>
In-Reply-To: <43245@nixpkgs.nixlore.dev>
References: <43245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43245#issuecomment-403440908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43245&attempt_id=6a0a66a7-c549-4c9b-a5c5-358e1fcb6fe6)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/lib  /nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/bin
patching script interpreter paths in /nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5
/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/d3aa78jf7pm9lk6ad67x4f21a068dxn6-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5...
wrapping `/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/bin/syncplay-server'...
wrapping `/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5/bin/syncplay'...
/nix/store/anaci0d89lnlhzb3sfi73lql4b7vbsbj-syncplay-1.5.5
```
