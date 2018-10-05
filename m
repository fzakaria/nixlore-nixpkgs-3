From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.8-6 -> 7.0.8-12
Date: Fri, 05 Oct 2018 13:36:01 +0000
Message-ID: <47851.c427368275@nixpkgs.nixlore.dev>
In-Reply-To: <47851@nixpkgs.nixlore.dev>
References: <47851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47851#issuecomment-427368275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47851&attempt_id=8ed943d9-dfbf-4711-88d9-6c1270c69f22)

Attempted: imagemagick7

Partial log (click to expand)
```
/nix/store/486q4fjclwbv416hy4w6dinqgb51yvrr-imagemagick-7.0.8-12/lib/libMagickCore-7.Q16HDRI.6.dylib: fixing dylib
/nix/store/486q4fjclwbv416hy4w6dinqgb51yvrr-imagemagick-7.0.8-12/lib/libMagickWand-7.Q16HDRI.6.dylib: fixing dylib
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3k8w3ldwh3njwigdxbhjj92ymwl3jl8l-imagemagick-7.0.8-12-dev/lib  /nix/store/3k8w3ldwh3njwigdxbhjj92ymwl3jl8l-imagemagick-7.0.8-12-dev/bin
patching script interpreter paths in /nix/store/3k8w3ldwh3njwigdxbhjj92ymwl3jl8l-imagemagick-7.0.8-12-dev
/nix/store/3k8w3ldwh3njwigdxbhjj92ymwl3jl8l-imagemagick-7.0.8-12-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/3k8w3ldwh3njwigdxbhjj92ymwl3jl8l-imagemagick-7.0.8-12-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
/nix/store/3k8w3ldwh3njwigdxbhjj92ymwl3jl8l-imagemagick-7.0.8-12-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/sh"
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/xvadyjx2sf7i54lgm3s1miipv5l1xnjm-imagemagick-7.0.8-12-doc
```
