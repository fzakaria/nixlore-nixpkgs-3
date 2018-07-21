From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 0.88.3 -> 1.0.0
Date: Sat, 21 Jul 2018 21:28:09 +0000
Message-ID: <43819.c406824562@nixpkgs.nixlore.dev>
In-Reply-To: <43819@nixpkgs.nixlore.dev>
References: <43819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43819#issuecomment-406824562
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43819&attempt_id=38df01a1-0cf2-427a-803a-941c985e0145)

Attempted: why3

Partial log (click to expand)
```
shrinking /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/lib/why3/commands/why3config
shrinking /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/lib/why3/commands/why3execute
shrinking /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/lib/ocaml/4.05.0/site-lib/why3/why3.cmxs
shrinking /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/lib/ocaml/4.05.0/site-lib/why3/why3extract.cmxs
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/lib  /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/bin
patching script interpreter paths in /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0
/nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0/lib/why3/why3-call-pvs: interpreter directive changed from "/bin/sh" to "/nix/store/z9qg7lpkrajdnlgw5pxp9yx984prl1fi-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0...
/nix/store/nizca2p4f81spi6klh8z7hg1liaib93h-why3-1.0.0
```
