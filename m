From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport 18.09] nextcloud module: init
Date: Thu, 04 Oct 2018 08:57:49 +0000
Message-ID: <47859.c426939729@nixpkgs.nixlore.dev>
In-Reply-To: <47859@nixpkgs.nixlore.dev>
References: <47859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47859#issuecomment-426939729
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47859&attempt_id=29c5f695-80f1-4bce-a09c-9b0a78b7bdb5)

Attempted: nextcloud

Partial log (click to expand)
```
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2p3ffl8iz7hrrnr9si0id2c07i6yr93z-nextcloud-14.0.1/lib
patching script interpreter paths in /nix/store/2p3ffl8iz7hrrnr9si0id2c07i6yr93z-nextcloud-14.0.1
/nix/store/2p3ffl8iz7hrrnr9si0id2c07i6yr93z-nextcloud-14.0.1
```
