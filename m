From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bepasty: make it a package again
Date: Mon, 09 Apr 2018 21:14:57 +0000
Message-ID: <38300.c379896329@nixpkgs.nixlore.dev>
In-Reply-To: <38300@nixpkgs.nixlore.dev>
References: <38300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38300#issuecomment-379896329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38300&attempt_id=f34d7522-bf77-48d5-a65c-dad9c74e6dec)

Attempted: bepasty

Partial log (click to expand)
```
   Compiling rustc_privacy v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_privacy)
   Compiling rustc_save_analysis v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_save_analysis)
   Compiling rustc_borrowck v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_borrowck)
   Compiling rustc_trans_utils v0.0.0 (file:///private/tmp/nix-build-rustc-1.25.0.drv-0/rustc-1.25.0-src/src/librustc_trans_utils)
building of '/nix/store/nvxlbn91xd5aixfkqkkd6baiy19pr6gs-rustc-1.25.0.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/nxr2zz5skkdww5bcgljkb1m6y7bi75lm-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bfcawq8gx831ylnafd8n96ayxmi5ajsq-geckodriver-unstable-2018-02-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/annfc2hnmzcbddmqj865f1hc1kb8fc28-python2.7-selenium-3.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x2g2xx2sfa3im9ixh8mkjhw757h4z26h-python2.7-bepasty-0.4.0.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/x2g2xx2sfa3im9ixh8mkjhw757h4z26h-python2.7-bepasty-0.4.0.drv' failed
```
