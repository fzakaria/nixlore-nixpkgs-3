From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecl: Use boehmgc
Date: Tue, 24 Apr 2018 00:29:19 +0000
Message-ID: <39391.c383764446@nixpkgs.nixlore.dev>
In-Reply-To: <39391@nixpkgs.nixlore.dev>
References: <39391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39391#issuecomment-383764446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39391&attempt_id=825fdd00-aac7-4345-8d88-b5892a73cbc6)

Attempted: maxima-ecl

Partial log (click to expand)
```
gzipping man pages under /nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/lib  /nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/libexec  /nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/bin
patching script interpreter paths in /nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0
/nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/libexec/maxima/5.41.0/mgnuplot: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/bin/.xmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/bin/.rmaxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
/nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0/bin/.maxima-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0...
/nix/store/50hld596lbvaixdp2s7ikfn3yrp17xjz-maxima-5.41.0
```
