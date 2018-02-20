From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiotray-ng: 0.2.0 -> 0.2.1
Date: Tue, 20 Feb 2018 15:01:38 +0000
Message-ID: <35219.c367004928@nixpkgs.nixlore.dev>
In-Reply-To: <35219@nixpkgs.nixlore.dev>
References: <35219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35219#issuecomment-367004928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35219&attempt_id=b0e68fde-8cad-4e55-a4d9-fe807cb7e65d)

Partial log (click to expand)
```
   Compiling cssparser v0.13.7
   Compiling kuchiki v0.6.0
   Compiling html-diff v0.0.5
building of '/nix/store/2nc60icc2px3rxppyhg7xha6kskhnz55-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/395mrkfxi7jjqnciqhlxrjnyiija6p2w-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/60v9zv5mc5yp57wl55bwk82ixzn1nmmf-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/rjkk9bxrsrpaj6wmz9w87h9z57c0fa1z-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3d7ibcivc2psm4innm7nwz0qdwgh0lj4-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zx0a0w4q4daakxvi4al1xwvr200fh2qg-radiotray-ng-0.2.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/zx0a0w4q4daakxvi4al1xwvr200fh2qg-radiotray-ng-0.2.1.drv' failed
```
