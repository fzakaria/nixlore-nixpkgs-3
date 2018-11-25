From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin-sipe: 1.23.3 -> 1.24.0
Date: Sun, 25 Nov 2018 13:21:56 +0000
Message-ID: <50658.c441440156@nixpkgs.nixlore.dev>
In-Reply-To: <50658@nixpkgs.nixlore.dev>
References: <50658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50658#issuecomment-441440156
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50658&attempt_id=7c74c50e-04b3-483b-9c4f-4c386eb81036)

Attempted: pidgin-sipe

Partial log (click to expand)
```
/nix/store/3x8czrlcb7h3pr873a796zry05r48h5c-gdb-8.2/bin/gcore: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/mwvxzfhg6jqs2dba10hifnwhhip1b0ph-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/3x8czrlcb7h3pr873a796zry05r48h5c-gdb-8.2...
cannot build derivation '/nix/store/qx0hfsbjz3hxsrmbk2ql9d571vyayif0-rustc-1.30.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s95k7l8lhbyzrm5pqcw9hxivag5xjdi3-cargo-1.30.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x248rl601q0hkksgl8gyh5vfy9r7rbki-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/zhy7bf7hd77blh033dl9dhw0achpgx1m-gst-plugins-bad-1.14.4.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/4lik55xv88p645lzaa3b65vw74g32gmx-farstream-0.2.8.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/vljgq6zlh5nf521p52f5y2jxmrhpij19-pidgin-2.13.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/2fh49jgb1h6vag5mhdgd5w1jzrrg3af8-pidgin-sipe-1.24.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2fh49jgb1h6vag5mhdgd5w1jzrrg3af8-pidgin-sipe-1.24.0.drv' failed
```
