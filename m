From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-1 -> 2.9.5-2
Date: Sat, 24 Feb 2018 07:05:53 +0000
Message-ID: <35448.c368206505@nixpkgs.nixlore.dev>
In-Reply-To: <35448@nixpkgs.nixlore.dev>
References: <35448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35448#issuecomment-368206505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35448&attempt_id=744ab168-6259-482b-b233-f7adfcdef346)

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3q888acrwl0sdrli4dy6sgbgiljh958m-testssl.sh-2.9.5-2/bin
patching script interpreter paths in /nix/store/3q888acrwl0sdrli4dy6sgbgiljh958m-testssl.sh-2.9.5-2
/nix/store/3q888acrwl0sdrli4dy6sgbgiljh958m-testssl.sh-2.9.5-2/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/3q888acrwl0sdrli4dy6sgbgiljh958m-testssl.sh-2.9.5-2
```
