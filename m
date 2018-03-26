From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RDY] init gpg python bindings + Alot: 0.5.1 -> 0.7.0
Date: Mon, 26 Mar 2018 20:26:27 +0000
Message-ID: <30429.c376300268@nixpkgs.nixlore.dev>
In-Reply-To: <30429@nixpkgs.nixlore.dev>
References: <30429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30429#issuecomment-376300268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30429&attempt_id=680d2e40-c72d-4c9d-a43e-ab037e796211)

Attempted: alot, gpgme

Partial log (click to expand)
```
   Compiling rustc_mir v0.0.0 (file:///build/rustc-1.24.0-src/src/librustc_mir)
building of '/nix/store/6mm6pr840z429p4l9mk62gh7mr6khj3k-rustc-1.24.0.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/68kg61kq3qlbfxdjan2s7hrd0fidyxri-cargo-0.24.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2fvhpqf8jjcdzvifkpipb5r41pwvxl2d-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/92wjazfxwjpwv6zkqr6xkdxcy1illhny-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/crcmgcgk9q8s2mjj595hn5104xiwdhvi-emacs-25.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/n1860wkakmh2hzx3aaqpivbkaf9ifm4l-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iw0hhzajgwd0x2cgpsbacrwsgn98x7sv-python2.7-python-notmuch-0.26.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a6lzm8azz82y8lrdqqr18j77jxjpch6n-python2.7-alot-0.7.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/a6lzm8azz82y8lrdqqr18j77jxjpch6n-python2.7-alot-0.7.drv' failed
```
