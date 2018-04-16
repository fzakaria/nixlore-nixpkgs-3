From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-iris: 3.14.2 -> 3.16.3
Date: Mon, 16 Apr 2018 20:15:55 +0000
Message-ID: <39011.c381734849@nixpkgs.nixlore.dev>
In-Reply-To: <39011@nixpkgs.nixlore.dev>
References: <39011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39011#issuecomment-381734849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39011&attempt_id=ca641358-103d-4ec3-8b69-452276431118)

Attempted: mopidy-iris

Partial log (click to expand)
```
   Compiling syntax_ext v0.0.0 (file:///build/rustc-1.25.0-src/src/libsyntax_ext)
building of '/nix/store/87v62806vy0ahlhfqn6ypn8iq1h65qzl-rustc-1.25.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/dhs5f4ayxpzx0v4jj7cq94dvk5zxhn4p-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/px6a9pslsp9fzv3d05r2f16cf4qyk3ix-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x01k2qh4dvr6d8nlcyalmxb7a73lpmhb-gst-plugins-bad-1.14.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mmjqmfwhd0bz9p9m2rfj6cjlcd8cs223-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wvy2jkil6q8xbvfcrpkigw3zvm2b7qw2-mopidy-2.1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hc3ny9spflhnfr9jlvglkcjigza0p1ih-mopidy-local-images-1.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yix58kdyyv5gc86fq00jix355m6hcp0l-Mopidy-Iris-3.16.3.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/yix58kdyyv5gc86fq00jix355m6hcp0l-Mopidy-Iris-3.16.3.drv' failed
```
