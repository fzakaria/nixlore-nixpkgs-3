From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpodder: 3.10.0 -> 3.10.1
Date: Tue, 20 Feb 2018 13:09:25 +0000
Message-ID: <35215.c366972140@nixpkgs.nixlore.dev>
In-Reply-To: <35215@nixpkgs.nixlore.dev>
References: <35215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35215#issuecomment-366972140
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35215&attempt_id=5de447de-8ca7-4146-9579-d60da52d81b7)

Partial log (click to expand)
```
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
building of '/nix/store/mvg072gpj8hci2n8y958y4cswhpmhm3b-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/8cj81hqyhnklzb11v9nm9i7ilxm783q1-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c9l67a987hcl2c3m0s26m0l30armhr5n-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rrii2ih9mawjxmx16vfdi1rl26wkdv53-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7y5rjf7knsr732f7z4mxgn814242wp03-icon-naming-utils-0.8.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d2mbwbsdasd85achi398prnfc8l5ip1j-adwaita-icon-theme-3.26.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9axjg0cdp20gmhmfxjva4mn4whb84ani-gpodder-3.10.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/9axjg0cdp20gmhmfxjva4mn4whb84ani-gpodder-3.10.1.drv' failed
```
