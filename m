From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-3 -> 2.9.5-4
Date: Mon, 09 Apr 2018 18:12:38 +0000
Message-ID: <38654.c379843923@nixpkgs.nixlore.dev>
In-Reply-To: <38654@nixpkgs.nixlore.dev>
References: <38654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38654#issuecomment-379843923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38654&attempt_id=4ad99f81-c3ec-4735-9c5f-d49266b565a2)

Attempted: testssl

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mbxdpd2yvsbkkhgl2b6ljr3f0agjirhq-testssl.sh-2.9.5-4/bin
patching script interpreter paths in /nix/store/mbxdpd2yvsbkkhgl2b6ljr3f0agjirhq-testssl.sh-2.9.5-4
/nix/store/mbxdpd2yvsbkkhgl2b6ljr3f0agjirhq-testssl.sh-2.9.5-4/bin/testssl.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/mbxdpd2yvsbkkhgl2b6ljr3f0agjirhq-testssl.sh-2.9.5-4
```
