From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easystroke: init at 0.6.0-9-gf7c1614
Date: Wed, 21 Mar 2018 06:54:14 +0000
Message-ID: <37353.c374847334@nixpkgs.nixlore.dev>
In-Reply-To: <37353@nixpkgs.nixlore.dev>
References: <37353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37353#issuecomment-374847334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37353&attempt_id=33eabc83-f912-4131-9ea2-bb7899d7dcb3)

Attempted: easystroke

Partial log (click to expand)
```
   Compiling rustc_save_analysis v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_save_analysis)
   Compiling rustc_plugin v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_plugin)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/wsycxxpy4fin6rmfmx67n1b5pdzjww20-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/byqkqqkjq1m38ikbxxrirk81d0wr4qns-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/azb669rka042skzps2bpc7m7bs1r5afm-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9m843nlahfvzxpcqhxqy1qb5cz6jwa5a-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wsgyalfxylcxbs6nlf4kd7p9cvxc1f1b-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b8si13r2gnai8zmr64bilk094xfzgrjx-easystroke-0.6.0-9-gf7c1614.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/b8si13r2gnai8zmr64bilk094xfzgrjx-easystroke-0.6.0-9-gf7c1614.drv' failed
```
