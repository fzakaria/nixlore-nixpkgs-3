From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Tue, 20 Mar 2018 17:57:59 +0000
Message-ID: <30429.c374696877@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-374696877
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=9c7b4848-1f0f-43cb-8c5d-8b74cf86917a)

Attempted: alot, gpgme

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z39d6dyfqhk47n5ak0l39jfr4byd973r-emacs-25.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/647mvp5wbl77a34wgysybs2m0j3d5ijv-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/10jnxjdm5z0ixsi831cswkp28mbkh5z2-python2.7-python-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kbfk3hz0cp9kf33zq88rbr641j7m5m9j-python2.7-alot-0.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/kbfk3hz0cp9kf33zq88rbr641j7m5m9j-python2.7-alot-0.7.drv' failed
```
