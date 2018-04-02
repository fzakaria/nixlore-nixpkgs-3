From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.4 -> 1.4.6
Date: Mon, 02 Apr 2018 16:13:11 +0000
Message-ID: <38338.c377966599@nixpkgs.nixlore.dev>
In-Reply-To: <38338@nixpkgs.nixlore.dev>
References: <38338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38338#issuecomment-377966599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38338&attempt_id=42d285f0-562b-49cd-90a6-d778240b29f0)

Attempted: maxima, lispPackages.iolib

Partial log (click to expand)
```
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/lib  /nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/libexec  /nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0
/nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0...
/nix/store/v1m72qwijhdwprvfw3ly535kr9kl7z61-maxima-5.41.0
/nix/store/hxl56lqrd9qwhmd0mr7drbc3l2pb154p-lisp-iolib-v0.8.3
```
