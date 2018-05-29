From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.transcrypt: 1.0.3 -> 1.1.0
Date: Tue, 29 May 2018 23:40:36 +0000
Message-ID: <41231.c392982634@nixpkgs.nixlore.dev>
In-Reply-To: <41231@nixpkgs.nixlore.dev>
References: <41231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41231#issuecomment-392982634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41231&attempt_id=ef174b08-432b-47d1-88b8-eacc5927de70)

Attempted: gitAndTools.transcrypt

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
gzipping man pages under /nix/store/qxby56318x9a2jppz092148m14rfp16v-transcrypt-1.1.0/share/man/
strip is /nix/store/r5mcn9vqq80v5pfqp45d7290cis7dwp4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxby56318x9a2jppz092148m14rfp16v-transcrypt-1.1.0/bin
patching script interpreter paths in /nix/store/qxby56318x9a2jppz092148m14rfp16v-transcrypt-1.1.0
/nix/store/qxby56318x9a2jppz092148m14rfp16v-transcrypt-1.1.0/bin/.transcrypt-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/i9g6883w05pyj9aa4sl8hn945qyy6j53-bash-4.4-p19/bin/bash"
/nix/store/qxby56318x9a2jppz092148m14rfp16v-transcrypt-1.1.0
```
