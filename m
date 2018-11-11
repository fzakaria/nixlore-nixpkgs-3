From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.5 -> 1.6.0
Date: Sun, 11 Nov 2018 01:10:49 +0000
Message-ID: <50213.c437635095@nixpkgs.nixlore.dev>
In-Reply-To: <50213@nixpkgs.nixlore.dev>
References: <50213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50213#issuecomment-437635095
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50213&attempt_id=746cd199-7bfd-4f75-8171-160684b2b963)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/lib  /nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/bin
patching script interpreter paths in /nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0
/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/bin/syncplay: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/16wqq9ihrkdim3x8xs1lkxa3f4l3p3ir-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0...
wrapping `/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/bin/syncplay'...
wrapping `/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0/bin/syncplay-server'...
/nix/store/am7c2rf918hdgwjdyrndsa62dh8naj76-syncplay-1.6.0
```
