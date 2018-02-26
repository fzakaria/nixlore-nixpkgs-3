From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dehydrated: 0.4.0 -> 0.5.0
Date: Mon, 26 Feb 2018 04:28:54 +0000
Message-ID: <35621.c368387150@nixpkgs.nixlore.dev>
In-Reply-To: <35621@nixpkgs.nixlore.dev>
References: <35621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35621#issuecomment-368387150
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35621&attempt_id=e7c55bcd-5605-4c48-8900-7cc7a5285c51)

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ycpm5wfp9908wvzk113nzi4yixwn8gbl-dehydrated-0.5.0/bin
patching script interpreter paths in /nix/store/ycpm5wfp9908wvzk113nzi4yixwn8gbl-dehydrated-0.5.0
/nix/store/ycpm5wfp9908wvzk113nzi4yixwn8gbl-dehydrated-0.5.0/bin/.dehydrated-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/ycpm5wfp9908wvzk113nzi4yixwn8gbl-dehydrated-0.5.0
```
