From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: 3.17 -> 3.18
Date: Fri, 24 Aug 2018 07:44:00 +0000
Message-ID: <45554.c415679841@nixpkgs.nixlore.dev>
In-Reply-To: <45554@nixpkgs.nixlore.dev>
References: <45554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45554#issuecomment-415679841
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45554&attempt_id=818b5984-de2b-4cb6-9be6-c1a6145df64e)

Attempted: nbd

Partial log (click to expand)
```
shrinking /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/bin/nbd-trdump
shrinking /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/bin/nbd-server
shrinking /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/sbin/nbd-client
gzipping man pages under /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/bin  /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/sbin
patching script interpreter paths in /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18
checking for references to /build in /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18...
moving /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/sbin/* to /nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18/bin
/nix/store/2lbn2nxdxdfx0bvgvfn1g5laia9qhnmj-nbd-3.18
```
