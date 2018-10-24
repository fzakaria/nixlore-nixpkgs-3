From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nipy: 0.4.0 -> 0.4.2
Date: Wed, 24 Oct 2018 08:46:19 +0000
Message-ID: <48973.c432568639@nixpkgs.nixlore.dev>
In-Reply-To: <48973@nixpkgs.nixlore.dev>
References: <48973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48973#issuecomment-432568639
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48973&attempt_id=8eabc9f5-6302-420c-81c6-37dfe6c8b442)

Attempted: python36Packages.nipy

Partial log (click to expand)
```
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/lib  /nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/bin
patching script interpreter paths in /nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2
checking for references to /build in /nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2...
wrapping `/nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/bin/nipy_3dto4d'...
wrapping `/nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/bin/nipy_4d_realign'...
wrapping `/nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/bin/nipy_4dto3d'...
wrapping `/nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/bin/nipy_diagnose'...
wrapping `/nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2/bin/nipy_tsdiffana'...
/nix/store/yhkhzgr9qpjc99r3h3qx80d3yicwnq9n-python3.6-nipy-0.4.2
```
