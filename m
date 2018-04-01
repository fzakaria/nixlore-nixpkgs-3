From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arangodb: 3.3.4 -> 3.3.5
Date: Sun, 01 Apr 2018 01:36:40 +0000
Message-ID: <38274.c377736138@nixpkgs.nixlore.dev>
In-Reply-To: <38274@nixpkgs.nixlore.dev>
References: <38274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38274#issuecomment-377736138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38274&attempt_id=577bdf1e-a22b-4dec-82e7-f3b747a65954)

Attempted: arangodb

Partial log (click to expand)
```
shrinking /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/bin/arangoexport
shrinking /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/bin/arangodump
shrinking /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/bin/arangobench
gzipping man pages under /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/bin  /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/sbin
patching script interpreter paths in /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5
checking for references to /build in /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5...
moving /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/sbin/* to /nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5/bin
/nix/store/x3pnd0yqf2j3pxl0i6k16ajpsa30x887-arangodb-3.3.5
```
