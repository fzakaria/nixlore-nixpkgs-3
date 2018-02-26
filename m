From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] delve: 0.12.2 -> 1.0.0
Date: Mon, 26 Feb 2018 05:03:54 +0000
Message-ID: <35610.c368391036@nixpkgs.nixlore.dev>
In-Reply-To: <35610@nixpkgs.nixlore.dev>
References: <35610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35610#issuecomment-368391036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35610&attempt_id=03e9d054-2fd4-4109-aea4-cd76ab0cec52)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lyxg9xfy3r2k5yzfdxy0qyskkanb702b-delve-1.0.0-bin/bin 
patching script interpreter paths in /nix/store/lyxg9xfy3r2k5yzfdxy0qyskkanb702b-delve-1.0.0-bin
checking for references to /tmp/nix-build-delve-1.0.0.drv-0 in /nix/store/lyxg9xfy3r2k5yzfdxy0qyskkanb702b-delve-1.0.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/fi6wqaa16xwcn74lqsz0lp9iaaaz4kfv-delve-1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/fi6wqaa16xwcn74lqsz0lp9iaaaz4kfv-delve-1.0.0
/nix/store/fi6wqaa16xwcn74lqsz0lp9iaaaz4kfv-delve-1.0.0/share/go/src/github.com/derekparker/delve/scripts/testsign: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/fi6wqaa16xwcn74lqsz0lp9iaaaz4kfv-delve-1.0.0/share/go/src/github.com/derekparker/delve/scripts/gencert.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
checking for references to /tmp/nix-build-delve-1.0.0.drv-0 in /nix/store/fi6wqaa16xwcn74lqsz0lp9iaaaz4kfv-delve-1.0.0...
/nix/store/lyxg9xfy3r2k5yzfdxy0qyskkanb702b-delve-1.0.0-bin
```
