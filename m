From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: 0.26.0 -> 0.26.6, 0.27.3 -> 0.27.4
Date: Tue, 07 Aug 2018 17:20:20 +0000
Message-ID: <44625.c411134757@nixpkgs.nixlore.dev>
In-Reply-To: <44625@nixpkgs.nixlore.dev>
References: <44625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44625#issuecomment-411134757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44625&attempt_id=cb021770-0499-402e-939e-e5882658825d)

Attempted: libgit2, libgit2_0_27

Partial log (click to expand)
```
cannot build derivation '/nix/store/64rl9kp71fxryag1fdwgb27ci1dh245l-xar-1.6.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/3i19qsc862daphbhzlx913w9d70limyi-MacOS_SDK-10.10.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/rshcw2vvz6ann7wip94v20qdkldpmxwf-cmake-3.11.2.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/c94zbi1gr9l72ni3d52m5nkwq1hja2i0-python2.7-gyp-2015-06-11.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/lfpwsngsd90r6cmpri9lhglm19mlqk98-apple-framework-IOKit.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zvssh0m5jan57adwzfgylywz0ipk3zml-http-parser-2.8.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/hs88cvilkm9yf0xzn9cbkl4pvvhgfy1c-apple-framework-Security.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/aks95mfc3hp8sz5yvb1x5w0mnri9iwf0-libgit2-0.26.6.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/yqz37nljmnv6hcnap5w2fh9agv2i31rb-libgit2-0.27.4.drv': 13 dependencies couldn't be built
error: build of '/nix/store/aks95mfc3hp8sz5yvb1x5w0mnri9iwf0-libgit2-0.26.6.drv', '/nix/store/yqz37nljmnv6hcnap5w2fh9agv2i31rb-libgit2-0.27.4.drv' failed
```
