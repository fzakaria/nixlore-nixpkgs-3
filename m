From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal: fix "play" subcommand
Date: Mon, 29 Oct 2018 23:35:43 +0000
Message-ID: <49422.c434119345@nixpkgs.nixlore.dev>
In-Reply-To: <49422@nixpkgs.nixlore.dev>
References: <49422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49422#issuecomment-434119345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49422&attempt_id=d8fc4a0e-a20d-423b-af05-1771dfe39aac)

Attempted: crystal, shards

The following builds were skipped because they don't evaluate on x86_64-darwin: mint

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash CRFLAGS=--release
crystal build src/shards.cr -o bin/shards --release
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/6raxi5jsnzmdih3wdzxy0qc6qcws0ayb-shards-0.8.1/bin
patching script interpreter paths in /nix/store/6raxi5jsnzmdih3wdzxy0qc6qcws0ayb-shards-0.8.1
/nix/store/143j7p0v3ggsnh9mwjkdi8xshampsw3v-crystal-0.26.0
/nix/store/6raxi5jsnzmdih3wdzxy0qc6qcws0ayb-shards-0.8.1
```
