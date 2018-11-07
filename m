From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: vim-go: make gocode, gocode-mod and keyify available to it
Date: Wed, 07 Nov 2018 08:13:54 +0000
Message-ID: <49815.c436539932@nixpkgs.nixlore.dev>
In-Reply-To: <49815@nixpkgs.nixlore.dev>
References: <49815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49815#issuecomment-436539932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49815&attempt_id=a890b50b-ec89-4c4a-9d4b-129f7187e5ae)

Attempted: gocode, gocode-gomod

The following builds were skipped because they don't evaluate on aarch64-linux: vimPlugins.vim-go

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/z6q3k7k8sbzy7v9qh839cy5bsr50j7dh-gocode-unstable-2018-11-05-bin
checking for references to /build in /nix/store/z6q3k7k8sbzy7v9qh839cy5bsr50j7dh-gocode-unstable-2018-11-05-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin/bin
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin
checking for references to /build in /nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/z6q3k7k8sbzy7v9qh839cy5bsr50j7dh-gocode-unstable-2018-11-05-bin
/nix/store/alrgx14aaq63cvgblbw9vbivhpip7sv2-gocode-gomod-unstable-2018-10-16-bin
```
