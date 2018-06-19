From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-secret: 0.2.3 -> 0.2.4
Date: Tue, 19 Jun 2018 19:39:56 +0000
Message-ID: <42264.c398520342@nixpkgs.nixlore.dev>
In-Reply-To: <42264@nixpkgs.nixlore.dev>
References: <42264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42264#issuecomment-398520342
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42264&attempt_id=d2c70489-1bc3-4083-8e46-950e836a9d23)

Attempted: git-secret

Partial log (click to expand)
```
building
build flags: SHELL=/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash
installing
post-installation fixup
gzipping man pages under /nix/store/yq6kgqp2an1nrlvq4gdizb3434db722s-git-secret-0.2.4/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yq6kgqp2an1nrlvq4gdizb3434db722s-git-secret-0.2.4/bin
patching script interpreter paths in /nix/store/yq6kgqp2an1nrlvq4gdizb3434db722s-git-secret-0.2.4
/nix/store/yq6kgqp2an1nrlvq4gdizb3434db722s-git-secret-0.2.4/bin/.git-secret-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/bash"
/nix/store/yq6kgqp2an1nrlvq4gdizb3434db722s-git-secret-0.2.4
```
