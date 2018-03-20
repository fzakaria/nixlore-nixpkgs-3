From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goxel: 0.7.2 -> 0.7.3
Date: Tue, 20 Mar 2018 12:03:31 +0000
Message-ID: <37431.c374573217@nixpkgs.nixlore.dev>
In-Reply-To: <37431@nixpkgs.nixlore.dev>
References: <37431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37431#issuecomment-374573217
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37431&attempt_id=d534f185-a6c7-47cd-b5ca-3cc37fdbd80e)

Attempted: goxel

Partial log (click to expand)
```
   Compiling rls-span v0.4.0
   Compiling rls-data v0.14.0
   Compiling rustc_errors v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_errors)
   Compiling backtrace v0.3.4
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gk368fqbhva52kj8f2pi86qffcmahfqf-goxel-0.7.3.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/gk368fqbhva52kj8f2pi86qffcmahfqf-goxel-0.7.3.drv' failed
```
