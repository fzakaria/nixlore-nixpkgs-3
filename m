From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.5.0 -> 0.5.1
Date: Mon, 13 Aug 2018 12:23:02 +0000
Message-ID: <44700.c412499998@nixpkgs.nixlore.dev>
In-Reply-To: <44700@nixpkgs.nixlore.dev>
References: <44700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44700#issuecomment-412499998
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44700&attempt_id=c637f28c-6d7e-453d-9943-079a6545ef1d)

Attempted: skim

Partial log (click to expand)
```

installing
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3cnjdfi1xb0036wyjb1vdsk9zk96gdhf-skim-0.5.1/bin
patching script interpreter paths in /nix/store/3cnjdfi1xb0036wyjb1vdsk9zk96gdhf-skim-0.5.1
/nix/store/3cnjdfi1xb0036wyjb1vdsk9zk96gdhf-skim-0.5.1/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/nbi44nhiqkas9ld5davqdwai6bm9963l-skim-0.5.1-vim
/nix/store/3cnjdfi1xb0036wyjb1vdsk9zk96gdhf-skim-0.5.1
```
