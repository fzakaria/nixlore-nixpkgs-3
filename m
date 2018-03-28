From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppp: fix build with newer kernel headers
Date: Wed, 28 Mar 2018 14:55:09 +0000
Message-ID: <38002.c376916628@nixpkgs.nixlore.dev>
In-Reply-To: <38002@nixpkgs.nixlore.dev>
References: <38002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38002#issuecomment-376916628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38002&attempt_id=8341ed01-b55c-4aae-a25b-9a692d2b39c7)

Attempted: ppp

Partial log (click to expand)
```
gzipping man pages under /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/lib  /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/bin  /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/sbin
patching script interpreter paths in /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7
/nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/bin/plog: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/bin/poff: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
/nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/bin/pon: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7...
moving /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/sbin/* to /nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7/bin
/nix/store/m1i4333y0304fzzsknw3wdx8d3gb66pp-ppp-2.4.7
```
