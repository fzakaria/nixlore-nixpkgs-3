From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.3 -> 1.5.4
Date: Sat, 07 Jul 2018 23:04:45 +0000
Message-ID: <43155.c403248525@nixpkgs.nixlore.dev>
In-Reply-To: <43155@nixpkgs.nixlore.dev>
References: <43155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43155#issuecomment-403248525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43155&attempt_id=524801d7-7ed0-4c98-b251-0a30433f7f3a)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/lib  /nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/bin
patching script interpreter paths in /nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4
/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4...
wrapping `/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/bin/syncplay'...
wrapping `/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4/bin/syncplay-server'...
/nix/store/wz2s86dagsnx6gpd78wk2adjw5a8zkd4-syncplay-1.5.4
```
