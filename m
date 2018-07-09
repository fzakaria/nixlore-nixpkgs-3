From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncplay: 1.5.3 -> 1.5.5
Date: Mon, 09 Jul 2018 10:58:43 +0000
Message-ID: <43245.c403440780@nixpkgs.nixlore.dev>
In-Reply-To: <43245@nixpkgs.nixlore.dev>
References: <43245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43245#issuecomment-403440780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43245&attempt_id=f9547a00-13dd-47a1-9834-c1857df8059a)

Attempted: syncplay

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/lib  /nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/bin
patching script interpreter paths in /nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5
/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/bin/syncplay-server: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/bin/syncplay: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/lib/syncplay/syncplayServer.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/lib/syncplay/syncplayClient.py: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2"
checking for references to /build in /nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5...
wrapping `/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/bin/syncplay'...
wrapping `/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5/bin/syncplay-server'...
/nix/store/g3f74z1bszarhgwi24xf2hsg2x2lz2vw-syncplay-1.5.5
```
