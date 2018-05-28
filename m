From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_emacs:_25.3_=E2=86=92_26.1?=
Date: Mon, 28 May 2018 16:55:48 +0000
Message-ID: <41181.c392570135@nixpkgs.nixlore.dev>
In-Reply-To: <41181@nixpkgs.nixlore.dev>
References: <41181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41181#issuecomment-392570135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41181&attempt_id=7e1bf0b1-cee8-4a3b-8a54-274e85f1dfde)

Attempted: emacs

Partial log (click to expand)
```
test [run-pass] run-pass/deriving-via-extension-hash-struct.rs ... ok
test [run-pass] run-pass/deriving-show.rs ... ok
test [run-pass] run-pass/deriving-via-extension-struct-empty.rs ... ok
test [run-pass] run-pass/deriving-show-2.rs ... ok
building of '/nix/store/iwv52k8g0r4brn2dpc10zhz7y40q245s-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/m1w2n07q9js00hbxw8r9g96v9r6pfrfs-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/hs4ykgrrnkbdixyli7q9z5m5j7yxy7xa-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/07081isg4q5km0abr0kmy1f98y6xidgc-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nij5pfvpz4k8jl6mmlavjg6dgh6bql2m-emacs-26.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/nij5pfvpz4k8jl6mmlavjg6dgh6bql2m-emacs-26.1.drv' failed
```
