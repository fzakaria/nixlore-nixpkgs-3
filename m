From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 23:25:05 +0000
Message-ID: <45055.c413370925@nixpkgs.nixlore.dev>
In-Reply-To: <45055@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#issuecomment-413370925
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45055&attempt_id=34cdbec5-0df7-433e-9f12-d03ef83027d8)

Attempted: slack-cli

Partial log (click to expand)
```
patching sources
configuring
no configure script, doing nothing
installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/l2774l1i1xcqp5gy6b931rg8k5kindj3-slack-cli-0.18.0/bin
patching script interpreter paths in /nix/store/l2774l1i1xcqp5gy6b931rg8k5kindj3-slack-cli-0.18.0
/nix/store/l2774l1i1xcqp5gy6b931rg8k5kindj3-slack-cli-0.18.0/bin/.slack-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/l2774l1i1xcqp5gy6b931rg8k5kindj3-slack-cli-0.18.0
```
