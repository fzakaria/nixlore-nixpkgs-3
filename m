From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Tue, 06 Nov 2018 06:38:03 +0000
Message-ID: <49815.c436146609@nixpkgs.nixlore.dev>
In-Reply-To: <49815@nixpkgs.nixlore.dev>
References: <49815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815#issuecomment-436146609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49815&attempt_id=a4cb421e-1709-4ed9-a7ce-de5d94aa370b)

Attempted: gocode, gocode-gomod

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin
shrinking /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin/bin/gocode-gomod
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin/bin
patching script interpreter paths in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin
checking for references to /build in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/z6q3k7k8sbzy7v9qh839cy5bsr50j7dh-gocode-unstable-2018-11-05-bin
/nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin
```
