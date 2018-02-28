From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rt: 4.4.0 -> 4.4.2
Date: Wed, 28 Feb 2018 03:59:48 +0000
Message-ID: <36004.c369114074@nixpkgs.nixlore.dev>
In-Reply-To: <36004@nixpkgs.nixlore.dev>
References: <36004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36004#issuecomment-369114074
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36004&attempt_id=aeecbfa3-b50d-4c41-899d-aeab3ae640d3)

Partial log (click to expand)
```
Removing empty /nix/store/wsh5dmmmc8krq48l20z8b84mm587dfi1-perl-Starlet-0.28/share/man/ and (possibly) its parents
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wsh5dmmmc8krq48l20z8b84mm587dfi1-perl-Starlet-0.28/lib
patching script interpreter paths in /nix/store/wsh5dmmmc8krq48l20z8b84mm587dfi1-perl-Starlet-0.28
gzipping man pages under /nix/store/26x211495gq3azvfkrglv79nhvzw2h6a-perl-Starlet-0.28-devdoc/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/26x211495gq3azvfkrglv79nhvzw2h6a-perl-Starlet-0.28-devdoc
cannot build derivation '/nix/store/465jcmd9phxma9vvldg9b31y3g811rrw-rt-perl-deps.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ymkvv9fgv8p8bg4ha1gbg3c2gkwb60hw-rt-4.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ymkvv9fgv8p8bg4ha1gbg3c2gkwb60hw-rt-4.4.2.drv' failed
```
