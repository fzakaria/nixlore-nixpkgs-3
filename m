From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.0 -> 0.2.1
Date: Tue, 20 Feb 2018 16:02:59 +0000
Message-ID: <35219.c367025646@nixpkgs.nixlore.dev>
In-Reply-To: <35219@nixpkgs.nixlore.dev>
References: <35219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35219#issuecomment-367025646
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35219&attempt_id=4eca0969-ae86-4d0a-9a6d-6492b70fd5de)

Partial log (click to expand)
```
   Compiling rustc_lint v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_lint)
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
   Compiling rustc_passes v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_passes)
building of '/nix/store/mvg072gpj8hci2n8y958y4cswhpmhm3b-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/8cj81hqyhnklzb11v9nm9i7ilxm783q1-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c9l67a987hcl2c3m0s26m0l30armhr5n-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/r30hlxh2lpg4z14xqc2410gxqwf36m7m-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rrii2ih9mawjxmx16vfdi1rl26wkdv53-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5x3zdd86ad7ik398vf5yijd84a1vy6za-radiotray-ng-0.2.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5x3zdd86ad7ik398vf5yijd84a1vy6za-radiotray-ng-0.2.1.drv' failed
```
