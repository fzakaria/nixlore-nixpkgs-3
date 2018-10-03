From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: 0.5.1 -> 0.6.1
Date: Wed, 03 Oct 2018 11:06:33 +0000
Message-ID: <47731.c426597146@nixpkgs.nixlore.dev>
In-Reply-To: <47731@nixpkgs.nixlore.dev>
References: <47731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47731#issuecomment-426597146
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47731&attempt_id=742a78f7-6468-4199-9c1d-12aa16f28153)

Attempted: kubectx

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7vdh1bvqbbfm6dk7l5m6l8i7hn75xnxx-kubectx/bin
patching script interpreter paths in /nix/store/7vdh1bvqbbfm6dk7l5m6l8i7hn75xnxx-kubectx
/nix/store/7vdh1bvqbbfm6dk7l5m6l8i7hn75xnxx-kubectx/bin/.kubectx-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/7vdh1bvqbbfm6dk7l5m6l8i7hn75xnxx-kubectx/bin/.kubens-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash"
/nix/store/7vdh1bvqbbfm6dk7l5m6l8i7hn75xnxx-kubectx
```
