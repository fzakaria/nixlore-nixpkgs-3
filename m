From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.efl: 1.20.6 -> 1.20.7
Date: Tue, 20 Mar 2018 09:03:18 +0000
Message-ID: <37416.c374522932@nixpkgs.nixlore.dev>
In-Reply-To: <37416@nixpkgs.nixlore.dev>
References: <37416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37416#issuecomment-374522932
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37416&attempt_id=3c97c75e-3000-4f60-9691-8039a83bf76d)

Attempted: enlightenment.efl

Partial log (click to expand)
```
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_save_analysis)
   Compiling rustc_privacy v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_privacy)
   Compiling rustc_plugin v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_plugin)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1ra83jz78j0lyd8rhnn3a19wfz10r1f9-efl-1.20.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1ra83jz78j0lyd8rhnn3a19wfz10r1f9-efl-1.20.7.drv' failed
```
