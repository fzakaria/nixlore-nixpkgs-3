From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 22 Jun 2018 11:19:59 +0000
Message-ID: <41894.c399409664@nixpkgs.nixlore.dev>
In-Reply-To: <41894@nixpkgs.nixlore.dev>
References: <41894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41894#issuecomment-399409664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41894&attempt_id=edebeedd-abe2-497c-9704-4b8db2aa12a6)

Attempted: jrnl, pirate-get, python

Partial log (click to expand)
```
Successfully installed jrnl-1.9.8
/private/tmp/nix-build-jrnl-1.9.8.drv-0/jrnl-1.9.8
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/42k0hr55mi4l0m407k3f6xnp9hhrh0l5-jrnl-1.9.8/lib  /nix/store/42k0hr55mi4l0m407k3f6xnp9hhrh0l5-jrnl-1.9.8/bin
patching script interpreter paths in /nix/store/42k0hr55mi4l0m407k3f6xnp9hhrh0l5-jrnl-1.9.8
wrapping `/nix/store/42k0hr55mi4l0m407k3f6xnp9hhrh0l5-jrnl-1.9.8/bin/jrnl'...
/nix/store/42k0hr55mi4l0m407k3f6xnp9hhrh0l5-jrnl-1.9.8
/nix/store/h246hwcg1cn7842mcrx5alx91y7fvr7p-pirate-get-0.3.1
/nix/store/hf17kbsbf43s040i0yyb8d1dizfjnb4s-python-2.7.15
```
