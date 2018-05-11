From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: 4.1.1 -> 4.1.2
Date: Fri, 11 May 2018 09:17:17 +0000
Message-ID: <40330.c388309523@nixpkgs.nixlore.dev>
In-Reply-To: <40330@nixpkgs.nixlore.dev>
References: <40330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40330#issuecomment-388309523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40330&attempt_id=08ba49f8-22cc-4cd6-9c9a-8fa2412b8776)

Attempted: pdfpc

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2
shrinking /nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2/bin/.pdfpc-wrapped
gzipping man pages under /nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2/bin
patching script interpreter paths in /nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2
checking for references to /build in /nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2...
/nix/store/c2hcrk26x5cl94karp9jznsp1rpdy7yq-pdfpc-4.1.2
```
