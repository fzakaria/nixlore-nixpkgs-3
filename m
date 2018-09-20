From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] links2: 2.16 -> 2.17
Date: Thu, 20 Sep 2018 15:52:27 +0000
Message-ID: <47000.c423235543@nixpkgs.nixlore.dev>
In-Reply-To: <47000@nixpkgs.nixlore.dev>
References: <47000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47000#issuecomment-423235543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47000&attempt_id=8e8887c2-920b-49ce-bf75-8695f56ea396)

Attempted: links2

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17/man to /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17
shrinking /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17/bin/links
gzipping man pages under /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17/bin
patching script interpreter paths in /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17
checking for references to /build in /nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17...
/nix/store/98nlicz56wmkl4k7b1spi0nw5g395h0z-links2-2.17
```
