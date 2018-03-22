From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Thu, 22 Mar 2018 00:37:56 +0000
Message-ID: <37316.c375140875@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-375140875
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=08f7374f-eb70-45c6-b9eb-36593c302f76)

Attempted: qutebrowser

Partial log (click to expand)
```
Building stage1 test artifacts (aarch64-unknown-linux-gnu -> aarch64-unknown-linux-gnu)
   Compiling term v0.0.0 (file:///build/rustc-1.24.0-src/src/libterm)
   Compiling getopts v0.2.15
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r8xsh2fdvxhl6mhfa63aa4qfjqkhp6il-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vfri8ksih9xlk0w49aybyn73z57xq6zw-qutebrowser-1.2.0.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/vfri8ksih9xlk0w49aybyn73z57xq6zw-qutebrowser-1.2.0.drv' failed
```
