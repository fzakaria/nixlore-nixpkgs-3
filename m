From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Helmfile updates (0.16.0 -> 0.19.0, use wrapProgram)
Date: Mon, 18 Jun 2018 20:41:19 +0000
Message-ID: <42099.c398188517@nixpkgs.nixlore.dev>
In-Reply-To: <42099@nixpkgs.nixlore.dev>
References: <42099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42099#issuecomment-398188517
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42099&attempt_id=c656ff56-73b8-42b5-ad40-26eabecba340)

Attempted: helmfile

Partial log (click to expand)
```
/private/tmp/nix-build-helmfile-0.19.0.drv-0/go /private/tmp/nix-build-helmfile-0.19.0.drv-0
/private/tmp/nix-build-helmfile-0.19.0.drv-0
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g7sbgz5z25ylr06km4b6l5bvpg954v1q-helmfile-0.19.0-bin/bin
patching script interpreter paths in /nix/store/g7sbgz5z25ylr06km4b6l5bvpg954v1q-helmfile-0.19.0-bin
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6qvxwz7ka8k52cd7wribxmhh91ajl8q1-helmfile-0.19.0
/nix/store/6qvxwz7ka8k52cd7wribxmhh91ajl8q1-helmfile-0.19.0/share/go/src/github.com/roboll/helmfile/test/integration/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/g7sbgz5z25ylr06km4b6l5bvpg954v1q-helmfile-0.19.0-bin
```
