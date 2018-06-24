From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_compose: 1.20.1 -> 1.21.2
Date: Sun, 24 Jun 2018 09:49:22 +0000
Message-ID: <42511.c399743726@nixpkgs.nixlore.dev>
In-Reply-To: <42511@nixpkgs.nixlore.dev>
References: <42511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42511#issuecomment-399743726
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42511&attempt_id=bfa50f61-cbde-44d7-a833-8e1f1c2479c2)

Attempted: docker_compose

Partial log (click to expand)
```
  The script docker-compose is installed in '/nix/store/050x4d62bip30qpi16brzxhdb3qcnlpc-docker-compose-1.21.2/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed docker-compose-1.21.2
/private/tmp/nix-build-docker-compose-1.21.2.drv-0/docker-compose-1.21.2
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/050x4d62bip30qpi16brzxhdb3qcnlpc-docker-compose-1.21.2/lib  /nix/store/050x4d62bip30qpi16brzxhdb3qcnlpc-docker-compose-1.21.2/bin
patching script interpreter paths in /nix/store/050x4d62bip30qpi16brzxhdb3qcnlpc-docker-compose-1.21.2
wrapping `/nix/store/050x4d62bip30qpi16brzxhdb3qcnlpc-docker-compose-1.21.2/bin/docker-compose'...
/nix/store/050x4d62bip30qpi16brzxhdb3qcnlpc-docker-compose-1.21.2
```
